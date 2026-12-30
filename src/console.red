Red [
	Title:   "Console of the page"
	File:	 %console.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		The text has three parts: what was printed, the prompt, and the line that the user edits. A line is evaluated
		by the actor of the key Enter, so the console also answers while a window opened by VIEW waits.
	}
]

console: context bind [
	pane:		 none
	prompt:		 ">> "
	cue:		 none									;-- prompt of the next lines of an unfinished expression
	prompt-at:	 1										;-- position of the prompt, if it is shown
	prompted?:	 no
	saved-line:	 ""										;-- the line edited by the user, while the prompt is hidden
	saved-caret: 0
	typed:		 make string! 1000						;-- lines of the expression that the user types
	history:	 make block! 100
	past:		 0										;-- place in the history, 0: the new line
	draft:		 ""										;-- the new line, while an older one is shown
	question:	 none									;-- text of the running ASK
	answer:		 none
	hidden?:	 no										;-- ASK/HIDE
	line-open?:	 no										;-- the last printed line is not ended
	color:		 none									;-- its name
	max-size:	 400'000								;-- characters kept
	painted:	 now/time/precise
	to-paint?:	 no

	card:		 none
	buttons:	 none									;-- STOP and CLEAR
	chips:		 none									;-- buttons with lines to try
	chips-label: none
	chips-row:	 32										;-- height of a row of them, with the space below

	start: function [parent [object!]][
		set 'card kit/make-card [title: "Console" icon: 'prompt]
		set 'pane text-pane/make-pane [wrap?: yes]
		pane/on-edit: :color-line
		pane/on-paste: :paste-lines
		pane/face/menu: ["Copy" copy "Paste" paste --- "Select all" select-all]
		pane/face/actors: make text-pane/pane-actors [
			on-key: func [face [object!] event [event!]][press-key event]
			on-time: func [face [object!] event [event!]][if to-paint? [refresh]]
		]
		set 'buttons reduce [
			kit/make-button [
				ground: 'title-color
				icon: 'clear
				height: 30
				width: 34
				action: does [clear-text text-pane/activate-pane pane]
			]
			kit/make-button [ground: 'title-color text: "Stop" icon: 'stop height: 30 action: does [runner/stop]]
		]
		buttons/2/face/visible?: no
		set 'chips make block! 5
		loop 5 [
			append chips chip: kit/make-button [ground: 'card-color height: 26 padding: 10 font: theme/fonts/small-code]
			chip/face/visible?: no
			chip/action: does compose [run-line get in (chip) 'text]
		]
		set 'chips-label make face! [
			type: 'base
			text: "Try"
			size: 30x18
			color: card-color
			options: [ground: card-color]
			font: theme/fonts/card-label
			para: make para! [align: 'left v-align: 'top]
		]
		append parent/pane reduce [card/face pane/face pane/caret-face buttons/1/face buttons/2/face chips-label]
		foreach chip chips [append parent/pane chip/face]
		append text-pane/panes pane
	]

	show-card: func ["Shows or hides the console" visible? [logic!]][
		kit/show-faces reduce [card/face pane/face buttons/1/face] visible?
		show-state runner/running?
		place-chips
		text-pane/place-caret pane
	]

	place: function ["Puts the console in an area" offset [pair!] size [pair!]][
		kit/place-card card offset size
		kit/place-buttons buttons offset + as-pair size/x - 8 kit/card-bar / 2 -8
		place-text
	]

	place-text: function ["Puts the text between the title and the lines to try"][
		low: max kit/card-radius place-chips
		pane/face/offset: card/offset + as-pair 1 kit/card-bar + 2
		text-pane/resize pane card/size - as-pair 2 kit/card-bar + 2 + low
		system/console/size: as-pair pane/columns max 1 pane/face/size/y / pane/cell/y
		refresh
	]

	place-chips: function [
		"Puts the lines to try at the bottom of the card, in as many rows as they need"
		return: [integer!]								;-- height of the rows
	][
		width: card/size/x - 48							;-- 46 pixels before the first chip, 2 after the last space
		rows: make block! 5
		room: 0											;-- left in the last row
		foreach chip chips [
			wide: chip/face/size/x + 6
			visible?: to logic! all [pane/face/visible? chip/text wide <= width]
			if visible? [
				if wide > room [
					append/only rows make block! 5
					room: width
				]
				append last rows chip
				room: room - wide
			]
			if chip/face/visible? <> visible? [chip/face/visible?: visible?]
		]
		place: card/offset + as-pair 46 card/size/y + 12 - (chips-row * length? rows)
		chips-label/offset: place - 32x9
		chips-label/visible?: not empty? rows
		foreach row rows [
			kit/place-buttons row place 6
			place/y: place/y + chips-row
		]
		chips-row * (length? rows) + 8
	]

	set-chips: function ["Shows lines that the user can try" lines [block!]][
		repeat index length? chips [
			chip: chips/:index
			chip/text: lines/:index
			kit/draw-button chip
		]
		if card/size/x > 0 [place-text]					;-- else the first layout does it
	]

	show-state: function ["Shows the button that stops a script" running? [logic!]][
		visible?: to logic! all [running? pane/face/visible?]
		if buttons/2/face/visible? <> visible? [
			buttons/2/face/visible?: visible?
			kit/place-buttons buttons card/offset + as-pair card/size/x - 8 kit/card-bar / 2 -8
		]
	]

	;-- Prompt and edited line

	show-prompt: function [][
		if prompted? [exit]
		if line-open? [add-text "^/" 'text-ink]
		set 'prompt-at 1 + length? pane/text
		either question [
			add-text question 'text-ink
		][
			add-text any [cue prompt] 'prompt-ink
		]
		pane/first-free: 1 + length? pane/text
		append pane/text saved-line
		text-pane/split-rows pane prompt-at
		pane/caret: pane/anchor: pane/first-free + saved-caret
		set 'prompted? yes
		color-line pane
	]

	hide-prompt: function [][
		unless prompted? [exit]
		set 'saved-line copy at pane/text pane/first-free
		set 'saved-caret max 0 pane/caret - pane/first-free
		remove-text prompt-at
		set 'prompted? no
	]

	remove-text: function ["Removes the end of the text" position [integer!]][
		clear at pane/text position
		runs: tail pane/runs
		while [all [not head? runs runs/-3 >= position]][runs: skip runs -3]
		clear runs
		text-pane/split-rows pane position
		pane/caret: pane/anchor: pane/first-free: 1 + length? pane/text
	]

	color-line: function [pane [object!]][
		runs: pane/runs
		runs: tail runs
		while [all [not head? runs runs/-3 >= pane/first-free]][runs: skip runs -3]
		clear runs
		unless question [
			highlighter/color-text at pane/text pane/first-free pane/runs clear pane/brackets
		]
	]

	set-line: func [text [string!]][
		clear at pane/text pane/first-free
		append pane/text text
		text-pane/split-rows pane pane/first-free
		clear pane/undo-list
		clear pane/redo-list
		pane/caret: pane/anchor: 1 + length? pane/text
		color-line pane
		refresh
	]

	get-line: func [return: [string!]][copy at pane/text pane/first-free]

	;-- Printed text

	add-text: function ["Adds a text at the end of the pane" text [string!] ink [word!]][
		position: 1 + length? pane/text
		append pane/text text
		repend pane/runs [position position + length? text ink]
	]

	print-text: function [
		"Prints a text"
		text	[string!]
		line?	[logic!]
		/with
			ink [word!]									;-- name of its color
	][
		if find/match text "*** " [text: clean-error text]
		before: runner/give-turn 'app
		was?: prompted?
		hide-prompt
		position: 1 + length? pane/text
		foreach part split text #"^/" [
			unless with [
				ink: case [
					line-open?				  [color]
					find/match part "***"	  ['error-ink]
					true					  ['text-ink]
				]
			]
			set 'color ink
			set 'line-open? yes
			add-text part ink
			add-text "^/" ink
			set 'line-open? no
		]
		unless line? [
			remove back tail pane/text					;-- the next text follows on the same line
			change skip tail pane/runs -2 1 + length? pane/text
			set 'line-open? yes
		]
		text-pane/split-rows pane position
		cut-text
		if was? [show-prompt]
		either (absolute now/time/precise - painted) > 0:0:0.05 [refresh][set 'to-paint? yes]
		runner/give-turn before
	]

	clean-error: function [
		"Removes the calls made by the app itself from the text of an error"
		text	[string!]
		return: [string!]
	][
		cleaned: make string! length? text
		foreach line split text lf [
			case [
				find/match line "*** Files:" []
				calls: find/match line "*** Stack:" [
					foreach name [" do-safe" " try-do"][calls: any [find/last/tail calls name calls]]
					calls: any [find/match calls " do-file" calls]
					unless empty? trim copy calls [repend cleaned ["*** Stack:" calls lf]]
				]
				true [repend cleaned [line lf]]
			]
		]
		remove back tail cleaned
		cleaned
	]

	cut-text: function ["Forgets the oldest lines"][
		if max-size > length? pane/text [exit]
		count: -1 + index? find/tail at pane/text max-size / 4 lf
		remove/part pane/text count
		runs: pane/runs
		while [runs/2 <= (count + 1)][runs: skip runs 3]
		remove/part pane/runs runs
		forall runs [
			runs/1: max 1 runs/1 - count
			runs/2: runs/2 - count
			runs: skip runs 2
		]
		text-pane/split-rows pane 1
	]

	refresh: func [][
		set 'to-paint? no
		set 'painted now/time/precise
		pane/caret: max pane/caret 1
		if prompted? [text-pane/show-caret pane]
		unless prompted? [pane/shift/y: 1'000'000  text-pane/limit-shift pane]
		text-pane/paint pane
		if pane/face/state [system/view/platform/redraw pane/face]	;-- at once, the script may not return soon
	]

	clear-text: func [][
		hide-prompt
		clear pane/text
		clear pane/runs
		set 'line-open? no
		text-pane/split-rows pane 1
		pane/caret: pane/anchor: 1
		show-prompt
		refresh
	]

	;-- Evaluation

	run-line: function ["Evaluates a line, or answers with it, as if the user typed it" line [string!]][
		show-prompt										;-- another line may still run
		set-line line
		press-enter
	]

	press-enter: function [][
		line: get-line
		text-pane/move-caret pane 1 + length? pane/text no
		append pane/text lf
		repend pane/runs [length? pane/text 1 + length? pane/text 'text-ink]
		text-pane/split-rows pane length? pane/text
		set 'prompted? no
		set 'saved-line make string! 80
		set 'saved-caret 0
		clear pane/undo-list
		clear pane/redo-list
		if question [
			set 'answer line
			system/view/platform/exit-event-loop
			exit
		]
		if all [not empty? line line <> history/1][insert history line]
		set 'past 0
		evaluate-line line
		show-prompt
		refresh
	]

	evaluate-line: function [line [string!]][
		append append typed line lf
		either system/console/check-delimiters typed [
			unless empty? system/console/delimiters [
				set 'cue rejoin [last system/console/delimiters "  "]
				exit
			]
		][]
		set 'cue none
		text: copy typed
		clear typed
		if parse text [any highlighter/blank][exit]
		runner/evaluate-text text
	]

	show-result: function [value [any-type!]][
		if unset? :value [exit]
		limit: max 20 pane/columns - 6
		text: any [
			attempt [either float? :value [form/part :value limit + 5][mold/part :value limit + 5]]
			"?"
		]
		if limit < length? text [append clear at text limit "..."]
		was?: prompted?
		hide-prompt
		if line-open? [print-text "" yes]
		add-text "== " 'result-ink
		position: 1 + length? pane/text
		append pane/text text
		highlighter/color-text at pane/text position pane/runs clear []
		add-text "^/" 'text-ink
		text-pane/split-rows pane position
		if was? [show-prompt]
	]

	ask-line: function [
		"Waits for a line typed by the user"
		text	[string!]
		hide?	[logic! none!]
		list	[block! none!]
		return: [string!]
	][
		before: runner/give-turn 'app
		was?: prompted?
		previous: question
		hide-prompt
		kept: reduce [saved-line saved-caret]
		set 'saved-line make string! 80
		set 'saved-caret 0
		set 'question text
		set 'hidden? to logic! hide?
		set 'answer none
		show-prompt
		text-pane/activate-pane pane
		refresh
		early: 0
		until [
			system/view/platform/do-event-loop no
			unless any [answer runner/to-stop?][early: early + 1]	;-- the window of the script was closed
			any [answer runner/to-stop?]
		]
		loop early [system/view/platform/exit-event-loop]
		text: answer
		unless text [hide-prompt]						;-- nobody answers this question any more
		set 'question previous
		set 'hidden? no
		set 'answer none
		set 'saved-line kept/1
		set 'saved-caret kept/2
		if was? [show-prompt]
		runner/give-turn before
		unless text [throw/name 'halt-request 'console]
		text
	]

	;-- Keys

	press-key: function [event [event!]][
		unless prompted? [exit]
		key: event/key
		case [
			key = #"^M"	[press-enter]
			key = #"^-"	[complete-word]
			key = #"^L"	[clear-text]
			key = #"^["	[
				clear typed
				set 'cue none
				set-line ""
				hide-prompt
				show-prompt
				refresh
			]
			all [find [up down] key not event/shift?][recall-line key = 'up]
			all [key = 'home not event/ctrl?][text-pane/move-caret pane pane/first-free to logic! event/shift?]
			true [
				if all [key = 'left not event/shift? pane/caret = pane/first-free pane/caret = pane/anchor][exit]
				text-pane/press-key pane event
			]
		]
	]

	recall-line: function [older? [logic!]][
		if past = 0 [set 'draft get-line]
		place: past + pick [1 -1] older?
		if any [place < 0 place > length? history][exit]
		set 'past place
		set-line copy either place = 0 [draft][history/:place]
	]

	complete-word: function [][
		line: get-line
		if empty? line [exit]
		position: pane/caret - pane/first-free
		found: red-complete-ctx/complete-input skip line position yes
		case [
			empty? found [exit]
			1 = length? found [
				set-line head copy head found/1
				pane/caret: pane/anchor: pane/first-free - 1 + index? found/1
				refresh
			]
			true [
				print-text form next found yes
				set-line head copy head found/1
				pane/caret: pane/anchor: pane/first-free - 1 + index? found/1
				refresh
			]
		]
	]

	paste-lines: function ["Evaluates each line of the clipboard, except the last one" pane [object!]][
		unless all [prompted? text: text-pane/get-clipboard][exit]
		lines: split text #"^/"
		text-pane/insert-text pane lines/1
		foreach line next lines [
			press-enter
			text-pane/insert-text pane line
		]
	]
] theme/colors
