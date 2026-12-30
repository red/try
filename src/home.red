Red [
	Title:   "First page"
	File:	 %home.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

home: context bind [
	headline: ["Small language." "Big dialects."]
	words: rejoin [
		{In Red, code is data. So each job gets its own little language: one for windows, one for drawings, one for
		parsing, and the ones that you invent. Everything runs }
		pick ["in your browser" "on your computer"] try-red-bridge/page?
		{: change the code, run it, then talk to your program from the console. Try Red is a Red program too: [read its
		code](?page).}
	]

	heading: none
	intro:	 none
	buttons: none
	faces:	 none

	start: function [
		parent		   [object!]
		show-examples  [function!]						;-- functions called by the two buttons
		show-tutorials [function!]
	][
		set 'heading make face! [
			type: 'base
			size: 440x120
			color: clear-color
			enabled?: no
			draw: compose [
				font (theme/fonts/headline)
				pen ink text 0x0 (headline/1)
				pen accent text 0x50 (headline/2)
			]
		]
		set 'intro prose/make-text words 460 theme/fonts/body
		set 'buttons reduce [
			kit/make-button [
				look: 'main
				ground: 'clear-color					;-- over the floor
				text: "Browse the examples"
				height: 38
				padding: 18
				action: :show-examples
			]
			kit/make-button [ground: 'clear-color text: "Learn Red" height: 38 padding: 18 action: :show-tutorials]
		]
		set 'faces reduce [floor/make-face heading intro buttons/1/face buttons/2/face]
		append parent/pane faces
	]

	fit: function [
		"Adapts the texts to a width, and returns the height that they need"
		width	[integer!]
		return: [integer!]
	][
		small?: width < 480
		heading/draw/2: pick reduce [theme/fonts/small-headline theme/fonts/headline] small?
		heading/draw/11: pick [0x42 0x50] small?
		prose/set-width intro min 480 width - 40
		intro/offset: pick [20x126 42x160] small?
		to integer! intro/offset/y + intro/size/y + 72
	]

	find-tower: function [
		"Returns the horizontal place of the tower, or NONE without room for it"
		width	[integer!]
		return: [integer! none!]
	][
		case [
			width >= 1080 [to integer! max 650 width * 54 / 100]
			width >= 1000 [none]							;-- the window of the script would hide it
			width > 680	  [width - 130]
		]
	]

	place: function ["Puts the texts and the floor under the bar" top [integer!] size [pair!]][
		fit size/x
		tower: find-tower size/x
		floor/face/offset: as-pair 0 top
		floor/set-size size to integer! min 560 size/x / 2 all [tower as-pair tower size/y - 78]
		x: intro/offset/x
		heading/offset: as-pair x - 2 top + either x < 40 [20][34]
		intro/offset: intro/offset + as-pair 0 top
		kit/place-buttons buttons as-pair x intro/offset/y + intro/size/y + 34 10
	]
] theme/colors
