Red [
	Title:   "Columns of texts, code boxes and rows"
	File:	 %document.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		A document is a scrolling panel with items, one under the other. Each kind of item has a function that gives
		it a width, puts its faces at the top left, and returns its height.
	}
]

document: context bind [
	item!: object [
		faces:	none
		gap:	12										;-- space above the item
		fit:	none									;-- func [width [integer!] return: [integer!]]
	]

	document!: object [
		scroller: none
		items:	  none
		width:	  0
	]

	make-document: func [parent [object!] return: [object!] /local new][
		new: make document! [scroller: kit/make-scroller]
		append parent/pane new/scroller/face
		new
	]

	set-items: function ["Replaces the content" target [object!] items [block!]][
		faces: make block! 40
		foreach item items [append faces item/faces]
		target/items: items
		target/width: 0
		target/scroller/content/pane: faces
		target/scroller/place: 0.0
	]

	place: function ["Puts the document in an area" target [object!] offset [pair!] size [pair!]][
		scroller: target/scroller
		scroller/face/offset: offset
		scroller/face/size: size
		width: size/x - 14
		if width <> target/width [
			target/width: width
			content: scroller/content
			faces: content/pane
			content/pane: none							;-- on Windows, a new size takes time when the face is shown
			y: 0
			foreach item target/items [
				if y > 0 [y: y + item/gap]
				tall: item/fit width
				foreach face item/faces [face/offset: face/offset + as-pair 0 y]
				y: y + tall
			]
			content/size: as-pair size/x y + 24
			content/pane: faces
		]
		kit/scroll-to scroller scroller/place
	]

	show-face: function ["Scrolls until a face can be seen" target [object!] face [object!]][
		scroller: target/scroller
		top: face/offset/y
		case [
			top < scroller/place [kit/slide-to scroller top - 40]
			top + face/size/y > (scroller/place + scroller/face/size/y) [
				kit/slide-to scroller top + face/size/y - scroller/face/size/y + 8
			]
		]
	]

	;-- Texts

	make-text: func [source [string!] font [object!] space [integer!] return: [object!]][
		make item! [
			faces: reduce [prose/make-text source 100 font]
			gap: space
			fit: func [width [integer!] return: [integer!]][
				faces/1/offset: 0x0
				prose/set-width faces/1 width
				faces/1/size/y
			]
		]
	]

	;-- Rows with a picture, a title and a few words

	row!: object [
		title:	   none
		about:	   none
		picture:   none									;-- Draw block of 52x40 pixels
		aside:	   none									;-- Draw block at the right end, it has negative places
		look:	   'row									;-- one of THEME/LOOKS
		action:	   none
		selected?: no
		face:	   none
		marks:	   none									;-- places in the Draw block: border, background, corner, aside, title
	]

	make-row: function [spec [block!] return: [object!]][
		row: make row! spec
		row/face: make face! [
			type: 'base
			offset: 0x0
			size: 0x56
			color: clear-color
			flags: [all-over]
			options: [cursor: hand]
			actors: row-actors
		]
		row/face/extra: row
		commands: compose/only [
			line-width 1 pen clear-color fill-pen clear-color
			box (0.5, 0.5) (0.5, 55.5) 9
			translate 8x8 (any [row/picture []])
			translate 0x8 (any [row/aside []])
			font (theme/fonts/label) pen ink text 72x9 (row/title)
			font (theme/fonts/small) pen soft-ink text 72x30 (row/about)
		]
		row/marks: collect [foreach place [4 6 9 15 20][keep/only at commands place]]
		paint-row row 'normal
		row/face/draw: commands
		row
	]

	paint-row: function [row [object!] state [word!] /local fill border ink][
		if row/selected? [state: 'selected]
		set [fill border ink] theme/looks/(row/look)/:state
		change row/marks/1 border
		change row/marks/2 fill
		change row/marks/5 ink
	]

	row-actors: object [
		on-over: func [face [object!] event [event!]][
			paint-row face/extra pick [normal hover] event/away?
			none										;-- the panel also receives the event
		]
		on-up: func [face [object!] event [event!] /local row][
			row: face/extra
			if within? event/offset 0x0 face/size [
				unless face/parent/extra/moved? [row/action]
			]
			none
		]
	]

	make-row-item: func [row [object!] space [integer!] return: [object!]][
		make item! [
			faces: reduce [row/face]
			gap: space
			fit: func [width [integer!] return: [integer!]][
				faces/1/offset: 0x0
				faces/1/size: as-pair width 56
				change faces/1/extra/marks/3 as-point2D width - 0.5 55.5
				change faces/1/extra/marks/4 as-pair either width < 320 [width + 200][width] 8	;-- hidden on a tiny screen
				56
			]
		]
	]

	;-- Boxes with code

	make-code: function [
		"Code in a box: a click runs it in the console"
		source	[string!]
		return: [object!]
	][
		pane: text-pane/make-pane [wrap?: yes padding: 14x11]
		append pane/text source
		highlighter/color-text pane/text pane/runs pane/brackets
		text-pane/set-font pane
		pane/on-paint: :paint-code-box
		pane/face/color: clear-color
		pane/face/actors: code-actors
		pane/face/options/cursor: 'hand
		make item! [
			faces: reduce [pane/face]
			fit: func [width [integer!] return: [integer!]][fit-code faces/1/extra width]
		]
	]

	fit-code: function [pane [object!] width [integer!] return: [integer!]][
		pane/face/offset: 0x0
		text-pane/resize pane as-pair width 100
		tall: to integer! (length? pane/rows) * pane/cell/y + (2 * pane/padding/y)
		text-pane/resize pane as-pair width tall
		text-pane/paint pane
		tall
	]

	paint-code-box: function [pane [object!] origin first-row last-row][
		low: pane/size/y - pane/padding/y - (pane/cell/y / 2)	;-- middle of the last line, usually the shortest one
		append pane/commands compose/only [
			pen card-line fill-pen (pick [box-hover box-color] pane/bar-lit?)
			box (0.5, 0.5) (as-point2D pane/size/x - 0.5 pane/size/y - 0.5) 9
			pen caret-color fill-pen caret-color
			translate (as-pair pane/size/x - 26 low - 8) (art/icons/run)
			line-width 1 pen off
		]
	]

	code-actors: object [
		on-over: func [face [object!] event [event!] /local pane lit?][
			pane: face/extra
			lit?: not event/away?
			if lit? <> pane/bar-lit? [
				pane/bar-lit?: lit?
				text-pane/paint pane
			]
			none
		]
		on-up: func [face [object!] event [event!]][
			if within? event/offset 0x0 face/size [
				unless face/parent/extra/moved? [console/run-line copy face/extra/text]
			]
			none
		]
	]

	make-foreign-code: function [
		"Code of another language, in a box with its name"
		name	[string!]
		source	[string!]
		return: [object!]
	][
		pane: text-pane/make-pane [wrap?: yes padding: 14x9]
		repend pane/text [newline source]			;-- the name of the language is on the first line
		repend pane/runs [1 1 + length? pane/text 'card-ink]
		text-pane/set-font pane
		pane/on-paint: :paint-other-box
		pane/face/color: clear-color
		pane/face/actors: none
		pane/face/flags: none
		pane/face/options/cursor: 'arrow
		size: kit/measure name theme/fonts/small-label
		label: make face! compose [
			type: 'base
			offset: 0x0
			size: (as-pair size/x + 2 18)
			text: (name)
			color: clear-color
			font: theme/fonts/card-label
			para: make para! [align: 'left v-align: 'top]
		]
		make item! [
			faces: reduce [pane/face label]
			fit: func [width [integer!] return: [integer!]][
				faces/2/offset: 14x7
				fit-code faces/1/extra width
			]
		]
	]

	paint-other-box: function [pane [object!] origin first-row last-row][
		append pane/commands compose [fill-pen other-color box 0x0 (pane/size) 9]
	]

	make-button-item: func [button [object!] return: [object!]][
		make item! [
			faces: reduce [button/face]
			fit: func [width [integer!] return: [integer!]][
				faces/1/offset: 0x0
				faces/1/size/y
			]
		]
	]

	;-- Boxes with something to do

	make-task: func [source [string!] return: [object!]][
		make item! [
			faces: reduce [
				make face! [type: 'base offset: 0x0 size: 0x0 color: clear-color enabled?: no]
				prose/make-text source 100 theme/fonts/body
			]
			gap: 16
			fit: function [width [integer!] return: [integer!]][
				prose/set-width faces/2 width - 30
				tall: faces/2/size/y + 44
				faces/1/offset: 0x0
				faces/2/offset: 16x33
				faces/1/size: as-pair width tall
				faces/1/draw: compose [
					pen off fill-pen task-color box 0x0 (as-pair width tall) 9
					fill-pen accent box 0x0 (as-pair 4 tall) 2
					font (theme/fonts/label) pen accent text 16x9 "Your turn"
				]
				tall
			]
		]
	]
] theme/colors
