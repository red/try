Red [
	Title:   "Drawn widgets"
	File:	 %kit.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		Each widget is an object with its own face and its own Draw block. The block is built once, then a change of
		state only replaces the colors in it.
	}
]

kit: context bind [
	drawn?: not try-red-bridge/page?					;-- few faces have a window: a list or a page draws its content

	probe-face: make-face 'rich-text						;-- a face of type text can have other sizes than a drawing
	probe-face/size: 5000x100

	measure: func ["Size of a text on one line of a drawing" text [string!] font [object!] return: [point2D!]][
		probe-face/font: font
		probe-face/text: text
		size-text probe-face
	]

	color-face: function [
		"Gives the colors of the current look to a face: its option GROUND is the name of the color behind it"
		face [object!]
	][
		ground: all [face/options select face/options 'ground]
		if ground [face/color: get ground]				;-- on Windows, each transparent face slows down the moves of the window
		case [
			face/type = 'rich-text [prose/color-styles face]
			face/draw			   [face/draw: face/draw]
		]
	]

	show-faces: function ["Shows or hides several faces" faces [block!] visible? [logic!]][
		foreach face faces [
			if face/visible? <> visible? [face/visible?: visible?]
		]
	]

	load-kept: func [
		"Returns the values of a file written by the app"
		file	[file!]
		return: [block!]								;-- empty if there is no such file
	][
		any [
			all [find read %./ file attempt [load/all file]]	;-- LOAD would ask the web server for an unknown file
			make block! 20
		]
	]

	pressed: none										;-- face under the mouse at the last press

	check-press: func [
		"Ends the release of a press that was not for the page: a double click on the title bar of a window makes it smaller"
		face	[object!]
		event	[event!]
		return: [word! none!]
	][
		switch event/type [
			down dbl-click [
				pressed: face
				none
			]
			up [either same? pressed face [pressed: none]['done]]
		]
	]

	send-wheel: function [
		"Gives the wheel to the face under the mouse: with a setting of Windows, the face that has the keyboard gets it"
		event	[event!]
		return: [word! none!]							;-- 'STOP if a face uses the wheel there
	][
		if event/type <> 'wheel [return none]
		face: event/face
		place: event/offset
		if all [face/type <> 'window within? place 0x0 face/size][return none]
		while [face/type <> 'window][
			place: place + face/offset
			face: face/parent
		]
		until [
			below: none
			foreach child any [face/pane []][
				if all [child/visible? child/enabled? within? place child/offset child/size][below: child]
			]
			if below [
				place: place - below/offset
				face: below
			]
			none? below
		]
		while [face][
			if all [face/actors in face/actors 'on-wheel][
				system/view/awake/with event face
				return 'stop
			]
			face: face/parent
		]
		none
	]

	;-- Buttons

	button!: object [
		look:	  'plain								;-- name in THEME/LOOKS
		ground:	  'page-color							;-- name of the color behind the button
		text:	  none
		icon:	  none									;-- name in ART/ICONS
		icon-last?: no									;-- the icon comes after the text
		font:	  none
		height:	  32
		width:	  none									;-- else the width of the content
		padding:  12
		radius:	  8
		action:	  none									;-- function called by a click
		selected?: no
		face:	  none
		state:	  'normal
		colors:	  none									;-- places of the colors in the Draw block
	]

	make-button: function [
		"Returns a button with its face"
		spec	[block!]
		return: [object!]
	][
		button: make button! spec
		button/font: any [button/font theme/fonts/label]
		button/face: make face! [
			type: 'base
			offset: 0x0
			color: get button/ground
			options: compose [cursor: hand ground: (button/ground)]
			actors: button-actors
		]
		button/face/extra: button
		draw-button button
		button
	]

	draw-button: function ["Makes the drawing again, after a change of the text or of the icon" button [object!]][
		room: either button/text [measure button/text button/font][0x0]
		wide: room/x + case [
			none? button/icon [0]
			button/text		  [23]
			true			  [16]
		]
		width: any [button/width to integer! button/padding * 2 + wide + 1]
		x: width - wide / 2
		y: button/height / 2
		commands: compose [
			line-width 1 pen black fill-pen black
			box (0.5, 0.5) (as-point2D width - 0.5 button/height - 0.5) (button/radius)
			pen black fill-pen black
		]
		button/colors: reduce [at commands 6 at commands 4 at commands 12 at commands 14]
		if button/icon [
			place: x
			either button/icon-last? [place: x + room/x + 7][x: x + 23]
			append commands compose/only [translate (as-point2D place y - 8) (art/icons/(button/icon))]
		]
		if button/text [append commands compose [font (button/font) text (as-point2D x y - (room/y / 2)) (button/text)]]
		button/face/size: as-pair width button/height
		paint-button button button/state
		button/face/draw: commands
	]

	paint-button: function [
		"Changes the colors for another state"
		button	[object!]
		state	[word!]
		/local fill border ink fill-place border-place ink-place icon-place
	][
		button/state: state
		if button/selected? [state: 'selected]
		set [fill border ink] select theme/looks/(button/look) state
		set [fill-place border-place ink-place icon-place] button/colors
		fill-place/1: fill
		border-place/1: border
		ink-place/1: ink
		icon-place/1: ink
	]

	set-label: func ["Changes the text of a button" button [object!] text [string!]][
		if button/text <> text [
			button/text: text
			draw-button button
		]
	]

	set-padding: func ["Changes the space beside the text of a button" button [object!] padding [integer!]][
		if button/padding <> padding [
			button/padding: padding
			draw-button button
		]
	]

	select-button: func ["Marks a button as the current one" button [object!] selected? [logic!]][
		button/selected?: selected?
		paint-button button button/state
	]

	button-actors: object [
		on-over: func [face [object!] event [event! object!]][paint-button face/extra pick [normal hover] event/away?]
		on-down: func [face [object!] event [event! object!]][paint-button face/extra 'pressed]
		on-up:	 func [face [object!] event [event! object!] /local button][
			button: face/extra
			paint-button button 'hover
			if within? event/offset 0x0 face/size [button/action]
		]
	]

	place-buttons: function [
		"Puts buttons in a row, from the left or from the right"
		buttons [block!]
		from	[pair!]									;-- middle of the side where the row starts
		gap		[integer!]								;-- negative to go to the left
	][
		x: from/x
		foreach button buttons [
			if button/face/visible? [
				size: button/face/size
				if gap < 0 [x: x - size/x]
				button/face/offset: as-pair x from/y - (size/y / 2)
				if gap > 0 [x: x + size/x]
				x: x + gap
			]
		]
	]

	;-- Cards with a title bar

	card!: object [
		title:	none
		icon:	none
		face:	none
		offset: 0x0
		size:	0x0
		label:	none									;-- place of the title in the Draw block
	]

	card-margin: 32										;-- room for the shadow
	card-bar:	 44										;-- height of the title bar
	card-radius: 12										;-- of the corners: the text above them stops there
	cards:		 make block! 2
	desk:		 none									;-- draws them under all the other faces, if DRAWN?

	make-desk: func [return: [object!]][
		desk: make face! [
			type: 'base
			offset: 0x0
			color: page-color
			options: [ground: page-color]
			enabled?: no
			draw: make block! 20
		]
	]

	make-card: function [parent [object!] spec [block!] return: [object!]][
		card: make card! spec
		card/face: make face! [
			type: 'base
			color: clear-color
			enabled?: no
		]
		append cards card
		unless drawn? [append parent/pane card/face]
		card
	]

	draw-cards: function ["Draws the cards that are shown" size [pair!]][
		commands: desk/draw
		modify commands 'owned none						;-- a single refresh, at the end
		clear commands
		foreach card cards [
			if card/face/visible? [repend commands ['translate card/face/offset card/face/draw]]
		]
		desk/size: size
		desk/draw: commands
	]

	make-shade: func [
		"Returns the drawing of the shadow of a card"
		low		[pair! point2D!]
		high	[pair! point2D!]
		return: [block!]
	][
		compose [pen off fill-pen title-color shadow 0x10 26 -6 card-shadow box (low) (high) (card-radius) shadow off]
	]

	place-card: function [card [object!] offset [pair!] size [pair!]][
		card/offset: offset
		card/size: size
		low: 1x1 * card-margin
		high: low + size
		body: as-pair low/x low/y + card-bar
		commands: make-shade low high
		append commands compose/only [
			fill-pen card-color
			box (body) (high) (card-radius)
			box (body) (as-pair high/x body/y + 14)
			fill-pen card-line box (body - 0x1) (as-pair high/x body/y)
			line-width 1 pen card-line fill-pen off
			box (low + (0.5, 0.5)) (high - (0.5, 0.5)) (card-radius)
			pen card-ink fill-pen card-ink
			translate (low + 16x14) (art/icons/(card/icon))
			font (theme/fonts/label) pen text-ink text (low + 42x13) (card/title)
		]
		card/label: back tail commands
		card/face/offset: offset - low
		card/face/size: size + (2 * low)
		card/face/draw: commands
	]

	set-title: func ["Changes the title of a card" card [object!] title [string!]][
		card/title: title
		if card/label [card/label/1: title]
	]

	;-- Lists and pages that move up and down

	scroller!: object [
		face:	 none									;-- shows a part of the content
		content: none									;-- panel with the faces, unless they are drawn
		bar:	 none
		faces:	 []
		height:	 0										;-- of the content
		place:	 0.0									;-- pixels hidden above
		aim:	 0.0									;-- where PLACE goes, step by step
		grip:	 none									;-- [mouse place] while the content or the bar is dragged
		moved?:	 no										;-- the last press was not a click

		;-- If the faces are drawn:
		mouse:	 none									;-- its place, if it is there
		lit:	 none									;-- face of the content under the mouse
		held:	 none									;-- face of the content that got the last press
	]

	make-scroller: function [return: [object!]][
		scroller: make scroller! []
		scroller/bar: make face! [
			type: 'base
			size: 8x40
			color: page-color
			options: [ground: page-color]
			visible?: no
			flags: [all-over]
			draw: copy [pen off fill-pen grip-color box 1x0 7x40 3]
			actors: bar-actors
		]
		scroller/face: either drawn? [
			make face! [
				type: 'base
				offset: 0x0
				size: 0x0
				color: page-color
				flags: [all-over]
				options: make block! [cursor: arrow ground: page-color]
				draw: make block! 60
				pane: reduce [scroller/bar]
				actors: scroller-actors
			]
		][
			scroller/content: make face! [
				type: 'panel
				offset: 0x0
				size: 0x0
				color: page-color
				options: [ground: page-color]
			]
			scroller/content/extra: scroller
			make face! [
				type: 'panel
				offset: 0x0
				size: 0x0
				color: page-color
				options: [ground: page-color]
				pane: reduce [scroller/content scroller/bar]
				actors: scroller-actors
			]
		]
		scroller/face/extra: scroller/bar/extra: scroller
		scroller
	]

	set-content: function [
		"Replaces the content, the next call of SCROLL-TO shows it"
		scroller [object!]
		faces	 [block!]
		height	 [number!]
	][
		scroller/faces: faces
		scroller/height: height
		either drawn? [
			foreach face faces [face/parent: scroller/face]
		][
			scroller/content/size: as-pair scroller/face/size/x height
			scroller/content/pane: faces
		]
	]

	draw-content: function ["Draws what can be seen of the content" scroller [object!]][
		commands: scroller/face/draw
		modify commands 'owned none						;-- a single refresh, at the end
		clear commands
		foreach card cards [							;-- its shadow goes under the content
			low: card/offset - scroller/face/offset
			if all [card/face/visible? low/x < (scroller/face/size/x + card-margin)][
				append commands make-shade low low + card/size
			]
		]
		top: round/to scroller/place 1
		end: top + scroller/face/size/y
		foreach face scroller/faces [
			if all [face/offset/y < end face/offset/y + face/size/y > top][
				place: face/offset - as-pair 0 top
				repend commands either face/type = 'rich-text [['text place face]][['translate place face/draw]]
			]
		]
		scroller/face/draw: commands
	]

	get-limit: func ["Highest place" scroller [object!] return: [number!]][
		max 0 scroller/height - scroller/face/size/y
	]

	scroll-to: function [scroller [object!] place [number!]][
		limit: get-limit scroller
		scroller/place: to float! max 0 min place limit
		either drawn? [
			follow-mouse scroller
			draw-content scroller
		][
			scroller/content/offset: as-pair 0 negate round/to scroller/place 1
		]
		bar: scroller/bar
		either limit > 0 [
			room: scroller/face/size
			long: to integer! max 32 room/y * room/y / scroller/height
			bar/size: as-pair 8 long
			bar/offset: as-pair room/x - 9 to integer! room/y - long * scroller/place / limit
			bar/draw/7: as-pair 7 long
			unless bar/visible? [bar/visible?: yes]
		][
			if bar/visible? [bar/visible?: no]
		]
	]

	slide-to: func ["Scrolls step by step" scroller [object!] place [number!]][
		scroller/aim: to float! max 0 min place get-limit scroller
		unless scroller/face/rate [scroller/face/rate: 60]	;-- a new value would restart the timer
	]

	;-- Events of a content that is drawn

	pointer: object [									;-- what the actors of its faces read in an event
		offset: 0x0
		away?:	no
	]

	send-event: function [
		"Calls an actor of a face of the content"
		scroller [object!]
		child	 [object! none!]
		name	 [word!]
		away?	 [logic!]								;-- the mouse has left it
	][
		unless all [child child/actors actor: select child/actors name][exit]
		pointer/away?: away?
		if scroller/mouse [pointer/offset: scroller/mouse - child/offset + as-pair 0 to integer! scroller/place]
		actor child pointer
	]

	find-child: function ["Returns the face of the content under the mouse" scroller [object!] return: [object! none!]][
		unless scroller/mouse [return none]
		place: scroller/mouse + as-pair 0 to integer! scroller/place
		found: none
		foreach face scroller/faces [
			if all [face/enabled? within? place face/offset face/size][found: face]
		]
		found
	]

	follow-mouse: function [
		"Tells the faces of the content that the mouse has come or gone"
		scroller [object!]
		return:	 [logic!]								;-- one of them can have another look
	][
		child: find-child scroller
		if all [scroller/held not same? child scroller/held][child: none]	;-- a press keeps the mouse
		moved?: not same? child scroller/lit
		if moved? [
			send-event scroller scroller/lit 'on-over yes
			scroller/lit: child
		]
		if any [moved? all [child child/type = 'rich-text]][	;-- a text has another shape of the mouse on its links
			send-event scroller child 'on-over no
		]
		shape: any [all [child child/options child/options/cursor] 'arrow]
		if shape <> scroller/face/options/cursor [scroller/face/options/cursor: shape]
		moved?
	]

	scroller-actors: object [
		on-wheel: func [face [object!] event [event!] /local scroller][
			scroller: face/extra
			slide-to scroller (either face/rate [scroller/aim][scroller/place]) - (event/picked * 90)
		]
		on-time: func [face [object!] event [event!] /local scroller step][
			scroller: face/extra
			step: scroller/aim - scroller/place
			either 1.0 > absolute step [
				face/rate: none
				scroll-to scroller scroller/aim
			][
				scroll-to scroller scroller/place + (step * 0.3)
			]
		]
		on-down: func [face [object!] event [event!] /local scroller][
			scroller: face/extra
			scroller/moved?: no
			scroller/grip: reduce [get-mouse scroller event scroller/place]
			if drawn? [
				scroller/mouse: event/offset
				follow-mouse scroller
				scroller/held: scroller/lit
				send-event scroller scroller/held 'on-down no
				draw-content scroller
			]
		]
		on-over: func [face [object!] event [event!] /local scroller step][
			scroller: face/extra
			scroller/mouse: unless event/away? [event/offset]
			if all [scroller/grip event/down?][
				step: scroller/grip/1 - get-mouse scroller event
				if 6 < absolute step [scroller/moved?: yes]
				if scroller/moved? [
					scroll-to scroller scroller/grip/2 + step
					exit
				]
			]
			if all [drawn? follow-mouse scroller][draw-content scroller]
		]
		on-up: func [face [object!] event [event!] /local scroller child][
			scroller: face/extra
			scroller/grip: none
			if drawn? [
				child: scroller/held
				scroller/held: none
				scroller/mouse: event/offset
				send-event scroller child 'on-up no
				unless face/visible? [scroller/mouse: none]	;-- the click has opened another page
				follow-mouse scroller
				draw-content scroller
			]
		]
	]

	get-mouse: function ["Height of the mouse in the panel" scroller [object!] event [event!] return: [number!]][
		face: event/face
		y: event/offset/y
		while [not same? face scroller/face][
			y: y + face/offset/y
			face: face/parent
		]
		y
	]

	bar-actors: object [
		on-down: func [face [object!] event [event!] /local scroller][
			scroller: face/extra
			scroller/grip: reduce [get-mouse scroller event scroller/place]
			'done
		]
		on-over: func [face [object!] event [event!] /local scroller room][
			scroller: face/extra
			face/draw/4: pick [grip-color grip-lit] event/away?
			if all [scroller/grip event/down?][
				room: max 1 scroller/face/size/y - face/size/y
				scroll-to scroller scroller/grip/2 + ((get-mouse scroller event) - scroller/grip/1 * (get-limit scroller) / room)
			]
			'done
		]
		on-up: func [face [object!] event [event!]][
			face/extra/grip: none
			'done
		]
	]
] theme/colors
