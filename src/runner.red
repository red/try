Red [
	Title:   "Evaluation of the scripts"
	File:	 %runner.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		A script starts once the previous one has ended: its windows are closed first, which ends its event loops.
		The scripts get a few functions that suit the page better, such as VIEW which opens the windows on the stage.
	}
]

runner: context bind [
	depth:		0										;-- evaluations in progress
	pending:	none									;-- [file text] of the script to start
	waiting:	none									;-- file of the script, until it opens a window
	to-stop?:	no
	stage:		[0x0 800x600]							;-- offset and size of the area for the windows, in the one of the app
	origin:		0x0										;-- place of the app on the screen
	frame:		either try-red-bridge/page? [2x33][16x39]	;-- what the borders and the title add to the size of a window
	on-change:	none									;-- function called when a script starts or ends
	on-window:	none									;-- function called before a script opens a window
	native:		none									;-- functions of Red that are replaced for the scripts
	world:		none									;-- all the words, with their values before the first script
	handlers:	none
	sync-field:	none									;-- event function of View
	reactions:	none									;-- the ones of the app
	launcher:	none									;-- face with the timer that starts the script
	main:		none									;-- window of the app
	turn:		'app									;-- whose code is running: APP or SCRIPT
	sync?:		yes										;-- value of AUTO-SYNC? for the script

	start: func [parent [object!]][
		main: parent
		launcher: make face! [
			type: 'base
			size: 1x1
			offset: 0x0
			visible?: no
			actors: object [
				on-time: func [face [object!] event [event!]][if zero? depth [start-pending]]
			]
		]
		append parent/pane launcher
		insert-event-func 'try-red func [face [object!] event [event!]][
			give-turn pick [app script] same? main event/window
			any [
				text-pane/catch-tab event
				kit/send-wheel event
				if same? main event/window [kit/check-press face event]
			]
		]
		replace-functions
		repair-fields
		keep-world
	]

	give-turn: function [
		"Keeps the value of AUTO-SYNC? chosen by the script apart from the one of the app"
		who		[word!]
		return: [word!]									;-- who had the turn before
	][
		before: turn
		if who <> before [
			if who = 'app [set 'sync? system/view/auto-sync?]
			system/view/auto-sync?: to logic! any [who = 'app sync?]
			set 'turn who
		]
		before
	]

	notify: function ["Tells the page that a script started or ended"][
		before: give-turn 'app
		if :on-change [on-change]
		give-turn before
	]

	;-- Functions for the scripts

	replace-functions: func [][
		native: object [
			view: :system/words/view
			wait: :system/words/wait
			do-events: :system/words/do-events
		]
		system/words/view: func spec-of :native/view [
			open-window spec tight options opts flags flgs no-wait no-sync
		]
		system/words/do-events: func spec-of :native/do-events [
			set/any 'result either no-wait [native/do-events/no-wait][native/do-events]
			give-turn 'script
			check-stop
			:result
		]
		system/words/wait: func [
			"Wait for a duration in seconds or specified time"
			value [number! time! block! none!]
			/local end left
		][
			either any [number? value time? value][
				left: to float! value
				end: now/precise + to time! left
				until [
					native/do-events/no-wait
					give-turn 'script
					check-stop
					left: to float! difference end now/precise
					if left > 0.0 [native/wait min left 0.015]
					left <= 0.0
				]
				none
			][
				native/wait value
			]
		]
		system/words/quit: system/words/q: func [
			"Stops evaluation and closes the windows of the script"
			/return status [integer!] "Return an exit status"
		][
			close-windows
			throw/name 'halt-request 'console
		]
	]

	repair-fields: function [
		"Lets the scripts receive the changes of a field: when there are reactions, the function of View ends the event"
	][
		place: next find system/view/handlers 'field-sync
		set 'sync-field :place/1
		change place func [face [object!] event [event!]][
			sync-field face event
			none
		]
	]

	keep-world: function [][
		words: words-of system/words
		values: make block! 2 * length? words
		foreach word words [repend values [word get/any word]]
		set 'world values
		set 'handlers copy system/view/handlers
		set 'reactions copy system/reactivity/relations
	]

	restore-world: function [
		"Gives their first values back to the words and to the settings, a script does not see what the last one has made"
		/local word value
	][
		append clear system/reactivity/relations reactions
		foreach [word value] world [
			unless same? get/any word :value [set/any word :value]
		]
		foreach word skip words-of system/words (length? world) / 2 [unset word]
		append clear system/view/handlers handlers
		expand-directives/clean []						;-- forgets the macros
		set 'sync? yes
		system/view/silent?: no
		system/view/debug?: no
		system/reactivity/debug?: no
		system/reactivity/eat-events?: yes
		system/console/prompt: ">> "
	]

	check-stop: func [][if to-stop? [throw/name 'halt-request 'console]]

	;-- Windows

	list-windows: function ["Returns the windows of the scripts, the last one at the end" return: [block!]][
		collect [foreach screen system/view/screens [keep screen/pane]]
	]

	close-windows: function [][foreach window reverse list-windows [unview/only window]]

	follow-app: function ["Moves the windows with the one of the app"][
		place: try-red-bridge/find-content main
		if place = origin [exit]
		move: place - origin
		set 'origin place
		foreach window list-windows [window/offset: window/offset + move]
	]

	set-stage: function ["Chooses the area for the windows: the open ones follow it" offset [pair!] size [pair!]][
		follow-app
		move: size / 2 + offset - (stage/2 / 2 + stage/1)
		set 'stage reduce [offset size]
		room: second try-red-bridge/find-area main
		foreach window list-windows [
			over: window/size - room
			if all [find-flag? window/flags 'resize any [over/x > 1 over/y > -29]][	;-- a maximized one is as large as the page
				window/size: min window/size to pair! room - frame
			]
			place: fit-place window window/offset + move
			if place <> window/offset [window/offset: place]
		]
	]

	open-window: function [
		spec tight options opts flags flgs no-wait no-sync
		/local result
	][
		check-stop
		window: case [
			object? spec [spec]
			tight		 [layout/tight spec]
			true		 [layout spec]
		]
		before: give-turn 'app
		if :on-window [on-window]
		give-turn before
		if window/type = 'window [
			if find append to block! flgs window/flags 'resize [
				room: second try-red-bridge/find-area main
				window/size: min window/size to pair! room - frame	;-- its actors and reactions adapt it
			]
			unless any [window/offset all [options find opts to set-word! 'offset]][place-window window]
		]
		shown?: system/view/auto-sync?
		set 'waiting none
		notify
		unless no-wait [
			give-turn 'app
			console/show-prompt
			console/refresh
			give-turn 'script
		]
		set/any 'result apply :native/view [
			window
			/options options opts
			/flags flags flgs
			/no-wait yes
			/no-sync no-sync
		]
		if window/state [
			try-red-bridge/attach-window window main
			unless no-wait [
				if no-sync [system/view/auto-sync?: no]
				window/state/4: yes						;-- as VIEW does: the loop ends with this window
				system/view/platform/do-event-loop no
			]
		]
		unless no-wait [set/any 'result ()]
		give-turn 'script
		system/view/auto-sync?: shown?
		notify
		:result
	]

	place-window: function ["Puts a window in the middle of the stage" window [object!]][
		place: stage/2 - window/size - frame / 2 + stage/1 + origin
		foreach other list-windows [
			if within? other/offset place - 1x1 3x3 [place: place + 26x26]
		]
		window/offset: fit-place window place
	]

	fit-place: function [
		"Returns the closest place where the whole window is on the screen, with a margin if it leaves room for one"
		window	[object!]
		place	[pair! point2D!]
		return: [pair!]
	][
		set [corner room] try-red-bridge/find-area main
		room: room - window/size - frame
		margin: max 0x0 min 20x20 room / 2
		to pair! round corner + max margin min place - corner room - margin
	]

	;-- Evaluation

	running?: func [return: [logic!]][
		to logic! any [pending depth > 0 not empty? list-windows]
	]

	run: func ["Starts a script, once the previous one has ended" file [file!] text [string!]][
		stop
		pending: reduce [file text]
		launcher/rate: 100
		if :on-change [on-change]
	]

	stop: func ["Ends the script and closes its windows"][
		to-stop?: depth > 0
		pending: none
		close-windows
		if console/question [system/view/platform/exit-event-loop]
	]

	start-pending: function [/local file text][
		launcher/rate: none
		unless pending [exit]
		set [file text] pending
		set 'pending none
		set 'to-stop? no
		restore-world
		change-dir home
		write file text
		wait 0											;-- a browser keeps the file before the script starts
		set 'waiting file
		console/run-line rejoin ["do " mold file]
		set 'waiting none
	]

	home: what-dir

	evaluate-text: function ["Evaluates a line of the console" text [string!] /local result][
		set 'depth depth + 1
		if :on-change [on-change]
		either error? code: try/keep [load/all text][
			show-error code
		][
			give-turn 'script
			set/any 'result system/console/try-do code
			give-turn 'app
			either error? :result [show-error result][console/show-result :result]
		]
		set 'depth depth - 1
		if zero? depth [set 'to-stop? no]
		if :on-change [on-change]
	]

	show-error: func [error [error!]][console/print-text/with form error yes 'error-ink]
] theme/colors
