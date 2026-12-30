Red [
	Title:   "Place where the windows of the scripts open"
	File:	 %stage.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

stage: context bind [
	face:	none
	button: none
	hint:	none

	start: func [parent [object!] run [function!]][
		face: make face! [
			type: 'base
			color: page-color
			options: [ground: page-color]
			enabled?: no
		]
		button: kit/make-button [
			look: 'main
			ground: 'clear-color
			text: "Run"
			icon: 'run
			height: 44
			padding: 26
			radius: 22
			font: theme/fonts/big-label
			action: :run
		]
		hint: make face! [
			type: 'base
			color: clear-color
			font: theme/fonts/hint
			para: make para! [align: 'center v-align: 'top]
		]
		append parent/pane reduce [face button/face hint]
	]

	show-card: func ["Shows or hides the stage" visible? [logic!]][
		face/visible?: visible?
		unless visible? [kit/show-faces reduce [button/face hint] no]
	]

	place: function [offset [pair!] size [pair!]][
		face/offset: offset
		face/size: size
		commands: compose [
			pen line-color line-width 1 fill-pen stage-color
			box (0.5, 0.5) (as-point2D size/x - 0.5 size/y - 0.5) 12
			pen off fill-pen dot-color
		]
		repeat row size/y - 12 / 22 [
			repeat column size/x - 12 / 22 [
				repend commands ['circle as-pair column * 22 row * 22 1]
			]
		]
		face/draw: commands
		button/face/offset: size - button/face/size / 2 + offset - 0x16
		hint/size: as-pair size/x - 40 40
		hint/offset: as-pair offset/x + 20 button/face/offset/y + 54
		runner/set-stage offset size
	]

	show-state: function [
		"Shows the button that runs the script, or that it runs without a window"
		file	 [file!]
		window?	 [logic!]								;-- the script opens a window
		running? [logic!]
		waiting	 [file! none!]							;-- the script that runs, until it opens a window
	][
		hint/text: rejoin case [
			not running? [[
				mold file pick [" will open its windows here" " will print its results in the console"] window?
				either theme/touch? [""]["^/Ctrl+Enter runs it from the editor"]
			]]
			waiting [[mold waiting pick [" is running..." " is running in the console"] window?]]
			true	[[""]]
		]
		kit/show-faces reduce [button/face] to logic! all [face/visible? not running?]
		kit/show-faces reduce [hint] face/visible?
	]
] theme/colors
