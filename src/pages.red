Red [
	Title:   "Main window and its pages"
	File:	 %pages.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

pages: context bind [
	window:	   none
	bar:	   none										;-- at the top of the window
	version:   none										;-- number beside the name of the site
	home-link: none										;-- the logo, a click on it opens the first page
	tabs:	   none										;-- buttons that choose the page
	links:	   none
	look-switch: none									;-- chooses between the light look and the dark one
	look-file: %try-red-look.txt
	page:	   'home									;-- one of NAMES
	names:	   [home examples tutorials changelog]
	bar-height: 60
	gap:	   20

	layouts: [											;-- parts of each page
		home	  [home editor console]
		examples  [list notes editor stage console]
		tutorials [lessons editor stage console]
		changelog [changelog]
	]
	panels: [											;-- a small screen shows a few parts at a time: [name label parts ...]
		home	  [code "Code" [home editor] result "Console" [home console]]
		examples  [list "Scripts" [list] code "Code" [notes editor] result "Result" [stage console]]
		tutorials [list "Lesson" [lessons console] code "Code" [editor] result "Result" [stage console]]
		changelog []
	]
	panel:		  [home code examples list tutorials list changelog list]	;-- the chosen one for each page
	panel-tabs:	  none									;-- buttons that choose it
	narrow-width: 1000									;-- size of the page that needs the panels
	narrow?:	  no
	started?:	  no
	sizing?:	  no									;-- a border of the window is dragged

	start: function [
		contents [object!]								;-- version, examples, lessons and changes
	][
		set 'version form contents/version
		theme/load-fonts
		theme/set-look find-look
		art/make-languages
		gallery/load-catalog contents/examples
		gallery/load-changes
		foreach chapter values-of contents/tour [lessons/load-lessons 'common chapter]
		foreach name [javascript python php java][lessons/load-lessons name contents/:name]
		set 'window make face! [
			type: 'window
			text: "Try Red"
			size: system/view/screens/1/size
			offset: 0x0
			color: page-color
			flags: find-flags
			pane: make block! 60
			actors: object [
				on-resizing: func [face [object!] event [event!]][set 'sizing? yes]
				on-resize: func [face [object!] event [event!]][
					set 'sizing? no
					if all [started? not find event/flags 'minimized][
						do-no-sync [							;-- all the parts move at the same time
							arrange
							show-state							;-- another part of the page can appear
						]
						show face
						show runner/list-windows				;-- those of the scripts follow, or hide
					]
				]
				on-move: func [face [object!] event [event!]][
					if any [sizing? not started? find event/flags 'minimized][exit]	;-- ON-RESIZE follows if SIZING?
					runner/follow-app
				]
				on-close: func [face [object!] event [event!]][
					keep-code
					unless try-red-bridge/page? [quit-return 0]	;-- a script can still wait for its window
				]
				on-down: func [face [object!] event [event!]][
					if all [same? face event/face not theme/touch?][activate-card event/offset]
				]
			]
		]
		unless try-red-bridge/page? [
			set [corner room] try-red-bridge/find-area window
			window/size: min 1440x860 to pair! room - runner/frame
			window/offset: room - window/size - runner/frame / 2 + corner
		]
		if kit/drawn? [append window/pane kit/make-desk]
		home/start window does [open-page 'examples] does [open-page 'tutorials]
		gallery/start window
		lessons/start window
		stage/start window does [run-script]
		editor/start window
		console/start window
		changelog/start window contents/versions
		start-bar
		runner/start window
		text-pane/set-font editor/pane
		text-pane/set-font console/pane

		editor/on-run: does [run-script]
		editor/on-reset: does [
			editor/set-code editor/file copy editor/original editor/original
			keep-code
		]
		gallery/on-pick: func [script [object!]][
			open-script script
			show-panel 'code
			show-address
		]
		lessons/on-code: :open-lesson-code
		runner/on-change: :show-state
		runner/on-window: does [show-panel 'result]

		arrange											;-- a face of Windows is faster to place before it is shown
		view/no-wait window
		screen: window/parent
		screen/pane: next screen/pane					;-- UNVIEW does not see the window of the app
		try-red-bridge/printer: func [text [string!] line? [logic!]][console/print-text text line?]
		try-red-bridge/reader: func [text [string!] hide? list][console/ask-line text hide? list]
		try-red-bridge/start
		console/pane/face/rate: 20

		gallery/select-script gallery/find-script %welcome.red
		open-script gallery/current
		open-page 'home
		console/show-prompt
		console/refresh
		text-pane/activate-pane console/pane
		floor/drop-tower
		unless any [
			open-address system/options/args
			narrow?										;-- the window would hide the texts
			gallery/current/edited						;-- it can contain an endless loop
		][
			run-script
		]
		set 'started? yes
	]

	activate-card: function [
		"Gives the keyboard to the editor or to the console, when the mouse is pressed beside its text"
		point [pair! point2D!]
	][
		foreach part reduce [editor console][
			if all [part/pane/face/visible? within? point part/card/offset part/card/size][
				text-pane/activate-pane part/pane
			]
		]
	]

	handle-events: func ["Handles the events until the app is closed"][
		until [
			do-events									;-- a script that is stopped can also end this loop
			none? window/state
		]
	]

	;-- Light or dark look

	find-look: func ["Returns the look chosen by the user, else the one of the system" return: [word!] /local kept][
		kept: first kit/load-kept look-file
		case [
			find [light dark] kept [kept]
			system/view/platform/OS-dark-mode? ['dark]
			true ['light]
		]
	]

	find-flags: func ["Returns the flags of the window for the current look" return: [block!]][
		either try-red-bridge/page? [
			pick [[fullscreen dark][fullscreen]] theme/look = 'dark
		][
			pick [[resize dark][resize]] theme/look = 'dark
		]
	]

	change-look: function ["Paints the page again with other colors" look [word!]][
		write runner/home/:look-file form look
		theme/set-look look
		window/color: page-color
		floor/show-look
		if kit/drawn? [									;-- the faces of the lists are not in the window
			foreach target reduce [gallery/list lessons/index lessons/page changelog/page][
				foreach face target/scroller/faces [kit/color-face face]
			]
		]
		foreach-face window [kit/color-face face]
	]

	start-bar: function [][
		set 'bar make face! [type: 'base size: 0x0 color: clear-color enabled?: no]
		set 'home-link make face! [
			type: 'base
			offset: 0x0
			size: 0x0
			color: glass-color
			options: [cursor: hand]
			actors: object [on-up: func [face [object!] event [event!]][open-page 'home]]
		]
		set 'tabs reduce [
			kit/make-button [look: 'tab ground: 'bar-color text: "Home" action: does [open-page 'home]]
			kit/make-button [look: 'tab ground: 'bar-color text: "Examples" action: does [open-page 'examples]]
			kit/make-button [look: 'tab ground: 'bar-color text: "Tutorials" action: does [open-page 'tutorials]]
			kit/make-button [look: 'tab ground: 'bar-color text: "Changelog" action: does [open-page 'changelog]]
		]
		set 'links reduce [
			kit/make-button [
				ground: 'bar-color
				text: "Download"
				action: does [browse https://www.red-lang.org/p/download.html]
			]
			kit/make-button [
				look: 'link
				ground: 'bar-color
				text: "GitHub"
				action: does [browse https://github.com/red/red]
			]
			kit/make-button [
				look: 'link
				ground: 'bar-color
				text: "Docs"
				action: does [browse https://github.com/red/docs/blob/master/en/SUMMARY.adoc]
			]
		]
		set 'panel-tabs make block! 3
		repeat index 3 [
			append panel-tabs kit/make-button compose/deep [
				look: 'tab
				text: ""
				action: does [show-panel pick panels/:page (index - 1 * 3 + 1)]
			]
		]
		set 'look-switch first layout/only/styles [
			day-night cursor hand with [flags: none] [change-look face/data]	;-- the keyboard stays where it is
		] day-night/styles
		repend window/pane [bar home-link look-switch]
		foreach button panel-tabs [append window/pane button/face]
		foreach button tabs [append window/pane button/face]
		foreach button links [append window/pane button/face]
	]

	open-page: function [name [word!]][
		set 'page name
		repeat index length? tabs [kit/select-button tabs/:index name = names/:index]
		case [
			all [name = 'examples editor/file = lessons/file][open-script gallery/current]
			all [name = 'tutorials lessons/current editor/file <> lessons/file][
				open-lesson-code lessons/edited-code lessons/shown-code
			]
		]
		arrange
		if name = 'examples [document/show-face gallery/list gallery/current/row/face]
		show-state
		show-address
	]

	show-panel: func ["Chooses what a small screen shows of the page" name [word!]][
		panel/:page: name
		if narrow? [
			arrange
			show-state
		]
	]

	;-- Places

	arrange: function ["Shows the parts of the page, and gives a place to each one"][
		size: window/size
		set 'narrow? size/x < narrow-width
		parts: find-parts size
		foreach name [home list notes lessons editor console stage changelog][
			show-part name to logic! find parts name
		]
		place-bar size
		case [
			page = 'changelog [
				show-panel-tabs no
				changelog/place as-pair 0 bar-height size - as-pair 0 bar-height
			]
			narrow?			  [arrange-narrow size parts]
			true			  [arrange-wide size]
		]
		if kit/drawn? [kit/draw-cards size]
		kit/show-faces runner/list-windows to logic! any [find parts 'stage all [page = 'home parts <> [home]]]
	]

	find-parts: function ["Returns the parts of the page that the window can show" size [pair!] return: [block!]][
		if any [not narrow? page = 'changelog][return layouts/:page]
		if page = 'home [
			room: size/y - bar-height - home/fit size/x
			if room > 600 [return layouts/home]
			if room < 240 [return [home]]
		]
		if all [page = 'tutorials panel/tutorials = 'list none? lessons/current][return [lessons]]
		third find panels/:page panel/:page
	]

	show-part: function [name [word!] visible? [logic!]][
		switch name [
			home	[kit/show-faces home/faces visible?]
			list	[kit/show-faces reduce [gallery/list/scroller/face] visible?]
			notes	[kit/show-faces gallery/info visible?]
			lessons [unless visible? [kit/show-faces lessons/get-faces no]]	;-- its function PLACE shows what is needed
			editor	[editor/show-card visible?]
			console [console/show-card visible?]
			stage	[stage/show-card visible?]
			changelog [changelog/show-page visible?]
		]
	]

	take-part: func [length [integer!] percents [integer!] return: [integer!]][to integer! length * percents / 100]

	arrange-wide: function [size [pair!]][
		show-panel-tabs no
		top: bar-height
		y: top + gap
		switch page [
			home [
				hero: max home/fit size/x min 420 take-part size/y 41
				home/place top as-pair size/x hero
				y: top + hero + 6
				room: size - as-pair 3 * gap y + gap
				wide: take-part room/x 55
				editor/place as-pair gap y as-pair wide room/y
				console/place as-pair 2 * gap + wide y as-pair room/x - wide room/y
				place-hero-stage top size/x hero
			]
			examples [
				list: 280
				room: size - as-pair list + (3 * gap) top + (2 * gap)
				wide: take-part room/x 53
				x: list + gap
				tall: gallery/place-info as-pair x + 4 y wide - 8
				editor/place as-pair x y + tall + 14 as-pair wide room/y - tall - 14
				place-stage as-pair x + wide + gap y as-pair room/x - wide room/y
				gallery/place as-pair 12 top + 14 as-pair list size/y - top - 14	;-- after the card, for its shadow
			]
			tutorials [
				list: 400
				room: size - as-pair list + (3 * gap) top + (2 * gap)
				wide: take-part room/x 53
				x: list + gap
				editor/place as-pair x y as-pair wide room/y
				place-stage as-pair x + wide + gap y as-pair room/x - wide room/y
				lessons/place as-pair gap y as-pair list - 4 size/y - y
			]
		]
	]

	arrange-narrow: function [size [pair!] parts [block!]][
		x: either size/x < 600 [6][gap]
		y: bar-height
		if page = 'home [
			hero: home/fit size/x
			if parts = [home][hero: max hero size/y - y]	;-- the floor goes down to the end of the page
			home/place y as-pair size/x hero
			place-hero-stage y size/x hero
			y: y + hero
		]
		tabs?: not any [parts = layouts/home parts = [home]]
		show-panel-tabs tabs?
		if tabs? [
			place-panel-tabs to integer! size/x / 2 y + 22
			y: y + 44
		]
		place: as-pair x y
		room: size - as-pair 2 * x y + x
		case [
			find parts 'list	[gallery/place place room]
			find parts 'stage	[place-stage place room]
			find parts 'lessons	[
				tall: either find parts 'console [take-part room/y 62][room/y]
				lessons/place place + 6x0 as-pair room/x - 8 tall
				if find parts 'console [console/place place + as-pair 0 tall as-pair room/x room/y - tall]
			]
			all [find parts 'editor find parts 'console][
				tall: take-part room/y - gap 55
				editor/place place as-pair room/x tall
				console/place place + as-pair 0 tall + gap as-pair room/x room/y - tall - gap
			]
			find parts 'console [console/place place room]
			find parts 'notes	[
				tall: 14 + gallery/place-info place + 4x4 room/x - 8
				editor/place place + as-pair 0 tall room - as-pair 0 tall
			]
			true				[editor/place place room]
		]
	]

	place-hero-stage: function [
		"Puts the windows on the floor, at the right of the texts and of the tower"
		top	   [integer!]
		width  [integer!]
		height [integer!]
	][
		either width > 680 [
			left: either width >= 1080 [125 + home/find-tower width][take-part width 64]
			runner/set-stage as-pair left top + 6 as-pair width - left - 24 height
		][
			runner/set-stage as-pair 0 top as-pair width height
		]
	]

	place-stage: function ["Puts the stage above the console, or at its left" offset [pair!] size [pair!]][
		either size/y < 380 [
			wide: size/x - gap / 2
			stage/place offset as-pair wide size/y
			console/place offset + as-pair wide + gap 0 as-pair wide size/y
		][
			tall: take-part size/y 52
			stage/place offset as-pair size/x tall
			console/place offset + as-pair 0 tall + gap as-pair size/x size/y - tall - gap
		]
	]

	show-panel-tabs: function [visible? [logic!] /local name label][
		repeat index length? panel-tabs [
			button: panel-tabs/:index
			set [name label] skip panels/:page index - 1 * 3
			button/face/visible?: shown?: to logic! all [visible? label]
			if shown? [
				kit/set-label button label
				kit/select-button button name = panel/:page
			]
		]
	]

	place-panel-tabs: function ["Puts the names of the panels in a row" x [integer!] y [integer!]][
		wide: -4
		foreach button panel-tabs [
			if button/face/visible? [wide: wide + button/face/size/x + 4]
		]
		kit/place-buttons panel-tabs as-pair x - (wide / 2) y 4
	]

	place-bar: function [size [pair!]][
		named?: size/x > 600							;-- room for the name of the site
		name: kit/measure "Try Red" theme/fonts/brand
		number: kit/measure version theme/fonts/small
		x: 79 + to integer! name/x
		wide: size/x
		if kit/drawn? [wide: max wide system/view/screens/1/size/x]	;-- a transparent face takes a new size slowly
		link: as-pair either named? [x][54] bar-height
		if any [bar/size/x <> wide home-link/size <> link][
			home-link/size: link
			bar/size: as-pair wide bar-height + 6
			bar/draw: compose/deep [
				pen off fill-pen bar-color
				shadow 0x1 5 0 bar-shadow box 0x0 (as-pair wide bar-height) shadow off
				(art/draw-logo either named? [18x7][8x7] 44)
				font (theme/fonts/brand) pen ink text 72x17 (either named? ["Try Red"][""])
				font (theme/fonts/small) pen soft-ink text (as-pair x 26) (either named? [version][""])
			]
		]
		look-switch/offset: as-pair size/x - look-switch/size/x - either named? [20][10] bar-height - look-switch/size/y / 2
		tabs/1/face/visible?: size/x > 450				;-- a phone only has the logo for this page
		foreach button tabs [kit/set-padding button min 12 to integer! size/x - 300 / 6]
		kit/place-buttons tabs as-pair case [named? [x + 15 + to integer! number/x] size/x > 450 [64] true [56]] bar-height / 2 either named? [4][2]
		tab: select last tabs 'face
		right: look-switch/offset/x - 14
		room: right - tab/offset/x - tab/size/x - 10
		foreach button links [
			room: room - button/face/size/x - 6
			button/face/visible?: room >= 0
		]
		kit/place-buttons links as-pair right bar-height / 2 -6
	]

	;-- Address of the page: ?clock opens an example, ?clock&run starts it, ?python opens its tutorials

	open-address: function [
		"Shows what an address asks for, or returns NO"
		words	[block!]								;-- the parts of the address
		return: [logic!]
		/local name option
	][
		set [name option] words
		unless all [name name: attempt [load name]][return no]
		case [
			script: gallery/find-script to file! rejoin [name ".red"][
				gallery/select-script script
				open-script script
				panel/examples: 'code
				open-page 'examples
				if all [option = "run" not script/edited][run-script]
			]
			find lessons/tracks name [
				lessons/choose-track name
				open-page 'tutorials
			]
			find names name [open-page name]
			true			[return no]
		]
		yes
	]

	show-address: func ["Shows the address of what is on the page"][
		if started? [
			try-red-bridge/show-address switch page [
				home	  ["./"]
				examples  [head clear find rejoin ["?" gallery/current/file] ".red"]
				tutorials [rejoin ["?" any [lessons/track 'tutorials]]]
				changelog ["?changelog"]
			]
		]
	]

	;-- Scripts

	open-script: function ["Loads a script in the editor" script [object!]][
		runner/stop
		keep-code
		editor/set-code script/file copy any [script/edited script/source] script/source
		console/set-chips []
		if page = 'examples [arrange]
		show-state
	]

	open-lesson-code: function [
		text	 [string!]
		original [string!]								;-- without the changes of the user
	][
		runner/stop
		keep-code
		editor/set-code lessons/file copy text original
		console/set-chips []
		show-state
	]

	keep-code: func ["Keeps the changes of the user, before the editor shows something else"][
		either editor/file = lessons/file [
			lessons/edited-code: editor/get-code
		][
			gallery/keep-code editor/file editor/get-code
		]
	]

	run-script: func [][
		if editor/add-header [
			console/print-text/with "A script starts with Red [...]: the editor has added it." yes 'comment-ink
		]
		keep-code
		show-panel 'result
		runner/run editor/file editor/get-code
		unless editor/file = lessons/file [console/set-chips gallery/current/tries]	;-- most of them use words of the script
	]

	show-state: function ["Shows whether a script runs"][
		running?: runner/running?
		code: editor/get-code
		if all [not running? find code {ask "}][console/set-chips []]	;-- they were answers to the script
		console/show-state running?
		stage/show-state editor/file to logic! find code "view" running? runner/waiting
	]
] theme/colors
