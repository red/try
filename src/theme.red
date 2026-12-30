Red [
	Title:   "Colors and fonts of the app"
	File:	 %theme.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		Each color has a name. The other components are bound to these names, so their drawings contain them, and Draw
		reads their values each time that it paints. A change of look only gives other values to the names. The fourth
		number of a color is its transparency.
	}
]

theme: context [
	palette: [											;-- name, light look, dark look
		clear-color		255.255.255.255	255.255.255.255	;-- shows what is behind, and lets the mouse go through
		glass-color		255.255.255.254	255.255.255.254	;-- shows what is behind, but stops the mouse

		;-- Page
		page-color		250.248.245		14.15.20
		bar-color		255.255.255		21.23.30
		bar-shadow		60.40.30.225	0.0.0.130
		line-color		230.225.218		46.50.62
		ink				27.29.36		232.234.240
		soft-ink		90.95.107		158.164.180
		accent			200.22.38		255.84.90
		hover-fill		242.238.232		33.36.46
		pressed-fill	234.228.220		42.46.58
		selected-fill	252.230.230		66.28.38
		selected-ink	190.20.36		255.140.142
		grip-color		150.140.130.130	120.128.146.130	;-- scroll bars
		grip-lit		120.110.100.80	150.158.176.90
		edge-color		60.40.30.215	255.255.255.220	;-- around the pictures
		shade-color		255.255.255.255	0.0.0.205		;-- over them

		;-- Buttons
		main-fill		200.22.38		200.22.38
		main-hover		222.40.54		222.40.54
		main-pressed	166.14.28		166.14.28
		main-ink		255.255.255		255.255.255
		plain-fill		255.255.255		30.33.42
		plain-line		222.216.208		54.58.72
		plain-hover		250.247.243		44.48.61
		plain-edge		200.192.182		84.91.110
		plain-pressed	240.235.228		24.26.34

		;-- Texts with marks, tasks of the lessons
		code-ink		158.18.42		255.158.150
		code-ground		246.236.230		46.36.43
		link-ink		28.98.190		122.182.255
		task-color		253.240.238		44.25.32

		;-- Place for the windows, floor of the first page
		stage-color		244.240.234		19.21.27
		dot-color		226.220.211		42.46.57
		floor-line		236.231.224		43.47.59
		floor-top		255.254.252		31.34.44
		floor-left		240.235.228		23.25.33
		floor-right		229.222.213		17.18.25

		;-- Cards of the editor and of the console, boxes with code
		card-color		255.255.255		22.24.31
		title-color		247.244.239		30.33.42
		card-line		226.220.212		48.52.65
		card-shadow		40.22.14.200	0.0.0.120
		card-ink		102.107.120		152.159.176
		number-ink		142.146.156		96.103.121		;-- number of a line
		selection-color	120.170.250.170	72.94.156.110
		row-color		246.243.238		29.32.41		;-- under the line of the caret
		pair-color		229.222.211		58.64.81		;-- under two brackets
		caret-color		200.22.38		255.96.100
		box-color		255.255.255		22.24.31
		box-hover		248.244.239		38.42.54
		other-color		242.238.232		27.29.38		;-- for the code of other languages

		;-- Parts of a code, or of what the console shows
		text-ink		36.40.50		222.226.235
		comment-ink		100.106.120		130.138.158
		string-ink		32.118.52		158.206.140
		value-ink		168.84.0		245.180.98		;-- the other literal values: numbers, dates, files...
		setter-ink		20.92.190		126.182.255		;-- set-words
		error-ink		200.22.38		255.110.110
		prompt-ink		200.22.38		255.96.100
		result-ink		100.106.120		130.138.158		;-- mark before a result
	]

	make-colors: function ["Returns an object with a word for each color" return: [object!] /local name light dark][
		object collect [
			foreach [name light dark] palette [keep reduce [to set-word! name light]]
		]
	]

	colors: make-colors
	look: 'light

	set-look: func [
		"Gives other values to all the colors"
		name	[word!]									;-- 'light or 'dark
	][
		look: name
		set colors extract/index palette 3 pick [3 2] look = 'dark
		color-fonts
	]

	;-- Buttons, tiles and rows: background, border and text for each state

	looks: bind [
		main  [
			normal	 [main-fill main-fill main-ink]
			hover	 [main-hover main-hover main-ink]
			pressed	 [main-pressed main-pressed main-ink]
		]
		plain [
			normal	 [plain-fill plain-line ink]
			hover	 [plain-hover plain-edge ink]
			pressed	 [plain-pressed plain-edge ink]
		]
		link  [
			normal	 [glass-color clear-color soft-ink]
			hover	 [hover-fill hover-fill ink]
			pressed	 [pressed-fill pressed-fill ink]
		]
		tab   [
			normal	 [glass-color clear-color soft-ink]
			hover	 [hover-fill hover-fill ink]
			pressed	 [pressed-fill pressed-fill ink]
			selected [selected-fill selected-fill selected-ink]
		]
		tile  [
			normal	 [plain-fill plain-line ink]
			hover	 [plain-fill plain-edge ink]
			selected [selected-fill accent selected-ink]
		]
		row   [
			normal	 [glass-color clear-color ink]
			hover	 [hover-fill hover-fill ink]
			selected [selected-fill selected-fill selected-ink]
		]
	] colors

	touch?: try-red-bridge/has-finger?					;-- the user points with a finger

	code-names: ["Cascadia Mono" "JetBrains Mono" "SF Mono" "Menlo" "Consolas" "DejaVu Sans Mono" "Roboto Mono"]
	fonts: none

	find-fixed-font: function [
		"Returns the first of the fonts that the computer has"
		names	[block!]
		return: [string!]
	][
		probe-face: make face! [type: 'text]
		foreach name names [
			probe-face/font: make font! compose [name: (name) size: 20]
			narrow: size-text/with probe-face "iiiiiiiiii"
			wide: size-text/with probe-face "MMMMMMMMMM"
			if narrow/x = wide/x [return name]			;-- else the browser has taken another font
		]
		"monospace"
	]

	load-fonts: function [][
		code-name: find-fixed-font code-names
		set 'fonts object [
			code:	  make font! compose [name: (code-name) size: 10 weight: 350]
			small-code: make font! compose [name: (code-name) size: 9]
			body:	  make font! [size: 11]
			small:	  make font! [size: 9]
			hint:	  make font! [size: 9]				;-- of a centered text: on Windows, a drawing cannot share it
			label:	  make font! [size: 10 weight: 600]
			small-label: make font! [size: 9 weight: 600]
			card-label: make font! [size: 9 weight: 600]
			brand:	  make font! [size: 15 weight: 700]
			title:	  make font! [size: 12 weight: 600]
			big-label: make font! [size: 12 weight: 600]
			heading:  make font! [size: 18 weight: 700]
			headline: make font! [size: 34 weight: 700]
			small-headline: make font! [size: 27 weight: 700]
			page-title: make font! [size: 27 weight: 700]
		]
	]

	color-fonts: func ["Colors the fonts of the texts that are not drawings"][
		fonts/body/color: fonts/title/color: fonts/heading/color: fonts/page-title/color: colors/ink
		fonts/small/color: fonts/hint/color: colors/soft-ink
		fonts/card-label/color: colors/card-ink
	]
]
