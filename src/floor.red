Red [
	Title:   "Tower on a floor of blocks that rise under the mouse"
	File:	 %floor.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		Each block of the floor follows its target height, and has the color of its height. The parts of the tower
		fall from the top, and each one starts a wave when it lands. The timer stops when nothing moves any more.
	}
]

floor: context bind [
	half:		35x14									;-- half of the size of a block, seen from above
	thickness:	16										;-- of a block at rest
	rise:		34.0									;-- height of a block under the mouse
	reach:		120.0									;-- distance at which the mouse moves the blocks
	wave-speed: 620.0									;-- pixels per second
	wave-width: 260.0
	wave-time:	2.1										;-- seconds
	fall:		460.0									;-- height from which the tower falls
	fall-time:	0.38
	softness:	0.075									;-- seconds: a block has then done two thirds of its way

	face:		none
	commands:	none									;-- Draw block
	blocks:		none									;-- [center height rest drawing ...]
	parts:		none									;-- of the tower: [landing-time drawing ...]
	base:		none									;-- center of the tower on the floor
	dropped:	none									;-- time at which the tower starts to fall
	landed?:	no
	pointer:	none
	moment:		none									;-- time of the last step
	waves:		none									;-- [center time strength ...]
	palette:	none									;-- colors of the three sides for each height

	make-face: func [return: [object!]][
		commands: make block! 1500
		blocks: make block! 1500
		parts: make block! 8
		waves: make block! 12
		make-palette
		face: make face! [
			type: 'base
			color: page-color
			options: [ground: page-color]
			flags: [all-over]
			actors: object [
				on-over: func [face [object!] event [event!]][
					pointer: either event/away? [none][event/offset]
					start-timer
				]
				on-down: func [face [object!] event [event!]][
					either all [base 100 > distance? event/offset base - 0x80][drop-tower][
						start-wave event/offset 0.8
					]
				]
				on-time: func [face [object!] event [event!]][move-all]
			]
		]
	]

	make-palette: function ["Finds the colors of the blocks, from the one of the floor to the red of the logo"][
		set 'palette make block! 13
		repeat step 13 [
			ratio: step - 1 / 12.0
			append/only palette reduce [
				mix floor-top 244.58.52 ratio
				mix floor-left 214.24.32 ratio
				mix floor-right 150.10.30 ratio
			]
		]
	]

	show-look: function ["Paints the blocks with the colors of the current look"][
		make-palette
		foreach [center height rest place] blocks [show-block place/2 height rest]
	]

	mix: func [low [tuple!] high [tuple!] ratio [float!] return: [tuple!]][
		to tuple! reduce [
			to integer! high/1 - low/1 * ratio + low/1
			to integer! high/2 - low/2 * ratio + low/2
			to integer! high/3 - low/3 * ratio + low/3
		]
	]

	set-size: function [
		"Builds the floor again"
		size   [pair!]
		border [integer!]								;-- where the blocks start, they are rare at first
		place  [pair! none!]							;-- of the tower
	][
		face/size: size
		modify commands 'owned none
		clear commands
		clear blocks
		clear parts
		append commands [pen floor-line line-width 1]
		set 'base either place [
			border: place/x - border // (2 * half/x) + border	;-- the blocks are aligned with the tower
			as-pair place/x round/to place/y 2 * half/y
		][none]
		shift: either place [place/x - 777][border - 195]	;-- all the widths have the blocks of 1440 pixels, or of 390
		repeat row size/y / half/y + 3 [
			y: row - 2 * half/y
			x: border + pick [0 35] even? row
			while [x < (size/x + half/x)][
				center: as-pair x y
				if (find-noise x - shift y) < power max 0.0 (x - border / 480.0) 1.5 [
					unless all [base under-tower? center][add-block center x - shift]
				]
				x: x + (2 * half/x)
			]
			if all [base y = base/y][add-tower]
		]
		face/draw: commands
	]

	find-noise: function ["Number from 0 to 1, always the same for a place" x [integer!] y [integer!] return: [float!]][
		value: 43758.5 * sine x * 12.9 + (y * 78.2)
		value - round/floor value
	]

	under-tower?: function [center [pair!] return: [logic!]][	;-- its base has three blocks on each side
		away: absolute center - base
		(away/x / half/x) + (away/y / half/y) < 3.1
	]

	add-block: function [center [pair!] x [integer!]][
		rest: either all [base 190 > distance? center base][0.0][
			3.5 * (sine x * 1.7) * cosine center/y * 2.9 + (x * 0.6)
		]
		left: 0 - half * 1x0
		front: half * 0x1
		right: half * 1x0
		drawing: compose [
			fill-pen white polygon (left) (0 - front) (right) (front)
			fill-pen white polygon (left) (front) (front) (left)
			fill-pen white polygon (right) (front) (front) (right)
		]
		repend commands ['translate as-point2D center/x center/y - rest drawing]
		repend blocks [center rest rest skip tail commands -2]
		show-block drawing rest rest
	]

	show-block: function [drawing [block!] height [number!] rest [number!]][
		colors: pick palette 1 + to integer! 12 * min 1.0 max 0.0 height - rest / rise
		drawing/2: colors/1
		drawing/9: colors/2
		drawing/16: colors/3
		down: height + thickness
		drawing/13: drawing/20: as-point2D 0 half/y + down
		drawing/14: as-point2D negate half/x down
		drawing/21: as-point2D half/x down
	]

	add-tower: function [][
		size: half/x * 3 / 0.429						;-- its base covers three blocks
		foreach [delay part] reduce [0.4 art/logo/1 0.7 art/logo/2 1.0 art/logo/3 1.35 art/logo/4][
			repend commands [
				'translate as-point2D 0 either landed? [0][negate fall]
				compose/deep/only [
					translate (as-point2D base/x - (size / 2) base/y - (size * 0.76))
					[scale (size / 100) (size / 100) (part)]
				]
			]
			repend parts [delay skip tail commands -2]
		]
	]

	start-timer: func [][
		unless face/rate [								;-- a new value would restart it at each move of the mouse
			moment: now/precise
			face/rate: 60
		]
	]

	drop-tower: func [][
		dropped: now/precise
		start-timer
	]

	start-wave: func [center [pair! point2D!] strength [float!]][
		repend waves [center now/precise strength]
		start-timer
	]

	get-target: function [center [pair!] time [date!] return: [float!]][
		height: 0.0
		if pointer [
			far: distance? center pointer
			if far < reach [height: 0.5 * rise * (1.0 + cosine 180.0 * far / reach)]
		]
		foreach [origin start strength] waves [
			front: wave-speed * to float! difference time start
			behind: front - distance? center origin
			if all [behind > 0.0 behind < wave-width][
				fading: 1.0 - (front / wave-speed / wave-time)
				height: height + (rise * strength * fading * sine 180.0 * behind / wave-width)
			]
		]
		height
	]

	move-all: function [/local center height rest place][
		time: now/precise
		share: 1.0 - exp (to float! difference moment time) / softness	;-- part of the way done since the last step
		set 'moment time
		while [all [not empty? waves wave-time < to float! difference time waves/2]][remove/part waves 3]
		modify commands 'owned none						;-- a single refresh, at the end
		moved?: move-tower time
		here: blocks
		while [not tail? here][
			set [center height rest place] here
			way: rest + (get-target center time) - height
			if 0.2 < absolute way [
				here/2: height: way * share + height
				place/1: as-point2D center/x center/y - height
				show-block place/2 height rest
				moved?: yes
			]
			here: skip here 4
		]
		face/draw: commands
		unless any [moved? not empty? waves][face/rate: none]
	]

	move-tower: function [time [date!] return: [logic!]][
		unless dropped [return no]
		passed: to float! difference time dropped
		last?: yes
		foreach [landing place] parts [
			ratio: min 1.0 max 0.0 passed - landing + fall-time / fall-time
			height: fall * (1.0 - (ratio * ratio))
			if all [height = 0.0 place/1/y <> 0][start-wave base 0.55]
			place/1: as-point2D 0 negate height
			if ratio < 1.0 [last?: no]
		]
		if last? [
			set 'dropped none
			set 'landed? yes
		]
		yes
	]
] theme/colors
