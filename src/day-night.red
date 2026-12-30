Red [
	Title:   "Day-night switch"
	File:	 %day-night.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 "Its field `data` contains the look, 'light or 'dark. LAYOUT gets the style with the refinement /styles."
]

day-night: context [
	find-window: function [
		"Returns the window holding a face, or NONE"
		face [object!]
	][
		while [all [face face/type <> 'window]][face: face/parent]
		face
	]

	palettes: [											;-- day, then night: track top and bottom, knob top and bottom, icon
		[120.175.238 180.215.252 255.204.70 246.142.30 255.255.255]	;-- colorful
		[20.16.58 52.42.120 252.243.210 224.205.150 72.56.156]
		[210.212.236 244.244.252 70.72.104 38.40.62 255.255.255]		;-- 2-color
		[26.28.46 50.52.78 255.255.255 208.210.230 44.46.74]
	]

	draw-switch: function [
		"Returns the Draw block of a day-night switch"
		t		  [float!]		"The knob's place: 0.0 (day, left) to 1.0 (night, right)"
		size	  [pair! point2D!]
		enabled?  [logic!]
		options	  [block! none!]	"The face's options: two-color? picks the 2-color palette"
	][
		w: size/x
		h: size/y
		e: t * t * (3 - (2 * t))						;-- eased: the knob starts and lands softly
		m: max 0.0 min 1.0 (e - 0.3) / 0.4				;-- the sun turns into the moon mid-way
		two?: all [options select options 'two-color?]
		if word? two? [two?: get two?]					;-- `two-color?: yes` holds the word YES
		day: pick palettes either two? [3][1]
		night: pick palettes either two? [4][2]
		pal: collect [repeat i 4 [keep (day/:i * (1 - e)) + (night/:i * e)]]
		tr: h / 2.0										;-- the track's end radius
		kr: tr - (h * 0.1)								;-- the knob's radius
		c: as-point2D tr + ((w - h) * e) tr			;-- the knob's center
		sc: c + as-point2D 0 h * 0.05					;-- its shadow's center
		track: compose [
			move (as-point2D tr 0)
			line (as-point2D w - tr 0)
			arc (as-point2D w - tr h) (tr) (tr) 0 sweep
			line (as-point2D tr h)
			arc (as-point2D tr 0) (tr) (tr) 0 sweep
		]
		blk: compose/deep [
			pen off
			fill-pen linear (pal/1) 0.0 (pal/2) 1.0 (0, 0) (as-point2D 0 h)		;-- the track
			box 0x0 (size) (tr)
			clip [(track)] [							;-- its inset shade, the knob's shadow
				fill-pen linear 0.0.0.180 0.0 0.0.0.255 0.45 (0, 0) (as-point2D 0 h)
				box 0x0 (size)
				fill-pen radial 0.0.0.110 0.55 0.0.0.255 1.0 (sc) (kr * 1.25)
				circle (sc) (kr * 1.25)
			]
			fill-pen linear (pal/3) 0.0 (pal/4) 1.0 (c - as-point2D 0 kr) (c + as-point2D 0 kr)	;-- the knob
			circle (c) (kr)
			fill-pen off
			line-width (kr * 0.15)
			line-cap round
		]
		k: 1 - (2 * m)									;-- the sun icon spins and shrinks away...
		if k > 0.05 [
			sun: compose [pen (day/5) circle 0x0 (kr * 0.28)]
			repeat i 8 [
				a: as-point2D cosine i * 45 sine i * 45
				append sun compose [line (a * kr * 0.5) (a * kr * 0.7)]
			]
			append blk compose/deep [translate (c) [rotate (90 * m) [scale (k) (k) [(sun)]]]]
		]
		k: (2 * m) - 1									;-- ...then the moon icon spins and grows
		if k > 0.05 [
			mr: kr * 0.5									;-- the crescent's outer radius
			o: as-point2D kr * -0.08 kr * 0.06			;-- its center
			p1: o + as-point2D mr * cosine -80 mr * sine -80	;-- its tips
			p2: o + as-point2D mr * cosine 10 mr * sine 10
			s: as-point2D kr * 0.42 kr * -0.36			;-- the star's center
			q: kr * 0.16									;-- its radius
			append blk compose/deep [
				translate (c) [rotate (-90 * (1 - m)) [scale (k) (k) [
					pen (night/5)
					shape [move (p1) arc (p2) (mr) (mr) 0 large arc (p1) (mr * 0.78) (mr * 0.78) 0 sweep]
					pen off
					fill-pen (night/5)
					shape [
						move (s - as-point2D 0 q)
						qcurve (s) (s + as-point2D q 0)
						qcurve (s) (s + as-point2D 0 q)
						qcurve (s) (s - as-point2D q 0)
						qcurve (s) (s - as-point2D 0 q)
					]
				]]]
			]
		]
		append blk compose [							;-- a thin edge, for light backgrounds
			pen 0.0.0.215
			fill-pen off
			line-width 1
			box (0.5, 0.5) (as-point2D w - 0.5 h - 0.5) (tr - 0.5)
		]
		unless enabled? [								;-- greyed
			append blk compose [pen off fill-pen 150.150.150.100 box 0x0 (size) (tr)]
		]
		blk
	]

	slide: function [
		"Moves a switch's knob to the side of its look: slides it once the switch is shown"
		face [object!]
		look
	][
		end: pick [1.0 0.0] look = 'dark
		either face/state [
			unless face/knob = end [face/rate: 50]		;-- STEP moves it 0.1 a tick: 200 ms
		][
			face/knob: end								;-- its reaction draws it
		]
	]

	step: function [
		"Moves a switch's knob one tick towards the side of its look"
		face [object!]
	][
		end: pick [1.0 0.0] face/data = 'dark
		d: end - face/knob
		face/knob: either 0.15 < absolute d [face/knob + (0.1 * sign? d)][end]	;-- lands on END: 0.1 steps drift
		if face/knob = end [face/rate: none]
	]

	window: none										;-- set while SYNC makes WATCH react to it
	watch: [follow 'window/flags]						;-- the lit-path only names the source; one block: one relation per window

	sync: function [
		"Gives a new switch the look of its window, which then moves it when its flags change"
		face [object!]
	][
		win: find-window face
		face/data: either all [win find-flag? win/flags 'dark]['dark]['light]
		if win [
			set 'window win
			react/later watch							;-- the same relation is not added twice
			set 'window none
		]
	]

	toggle: function [
		"Flips a switch and the look of its window, then calls its on-change actor"
		face  [object!]
		event [event!]
	][
		face/data: pick [light dark] face/data = 'dark
		if win: find-window face [
			either face/data = 'dark [set-flag win 'dark][set-flag/clear win 'dark]	;-- WATCH moves the window's switches
		]
		do-actor face event 'change
	]

	follow: function [
		"Moves the switches of each window to its look"
	][
		foreach screen system/view/screens [
			foreach win screen/pane [
				look: pick [dark light] find-flag? win/flags 'dark
				foreach-face/with win [face/data: look][all [face/type = 'base in face 'knob find [light dark] face/data face/data <> look]]
			]
		]
	]

	styles: [
		day-night [
			default-actor: on-change
			template: [
				type: 'base size: 50x26 color: none data: 'light flags: 'focusable knob: 0.0
				actors: [
					on-create:	func [face event][day-night/sync face]
					on-down:	func [face event][day-night/toggle face event]
					on-key:		func [face event][if find [#" " #"^M"] event/key [day-night/toggle face event]]
					on-time:	func [face event][day-night/step face]
				]
			]
			init: [										;-- copies: this block is bound to each new face
				react/later copy/deep [self/draw: day-night/draw-switch self/knob self/size self/enabled? self/options]
				react/later copy/deep [day-night/slide self self/data]
			]
		]
	]
]
