Red [
	Title:   "Text engine of the editor and of the console"
	File:	 %text-pane.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		A pane paints a text with Draw on a face of its own. The text is a single string, cut in rows. All the
		characters have the same width, except the wide ones which take two cells. A position is the index of a
		character in the string: the caret is before it.
	}
]

text-pane: context bind [
	tab-size:	4
	bar-width:	12										;-- place of the scroll bars
	plain:		charset [#" " - #"~"]
	special:	complement plain
	wide:		charset [								;-- characters that take two cells
		#"^(1100)" - #"^(115F)" #"^(2E80)" - #"^(A4CF)" #"^(AC00)" - #"^(D7A3)" #"^(F900)" - #"^(FAFF)"
		#"^(FE30)" - #"^(FE6F)" #"^(FF00)" - #"^(FF60)" #"^(FFE0)" - #"^(FFE6)"
		#"^(2654)" - #"^(265F)" #"^(26BD)" #"^(1F300)" - #"^(1FAFF)"	;-- chess, a ball, emoji
	]
	word-char:	complement charset { ^-^/^M"[](){};}

	pane!: object [
		face:		none								;-- the face that shows the text
		caret-face: none
		commands:	none								;-- its Draw block
		size:		0x0
		padding:	12x10								;-- between the text and the borders
		gutter:		0									;-- width of the line numbers
		cell:		8x20								;-- size of a character
		text:		none
		rows:		none								;-- position of the first character of each row
		runs:		none								;-- [start end name-of-color ...]
		brackets:	none								;-- [position character ...]
		wrap?:		no									;-- long lines are cut
		columns:	80									;-- number of cells in a row
		first-free: 1									;-- the user can only change what follows this position
		caret:		1
		anchor:		1									;-- other end of the selection
		aim:		none								;-- column kept when the caret moves up and down
		shift:		0x0									;-- pixels hidden above and at the left
		width:		0									;-- the longest row, in columns
		focused?:	no
		dragging:	none								;-- 'text, 'bar or 'low-bar while a button is held, 'finger on a phone
		grip:		0									;-- place of the mouse in the bar, or of the finger in the face
		moved?:		no									;-- the finger scrolls the text, it is not a tap
		pressed:	none								;-- time at which the finger came
		bar-lit?:	no
		undo-list:	none								;-- [position removed inserted ...]
		redo-list:	none
		on-edit:	none								;-- function called after a change made by the user
		on-paint:	none								;-- function called to paint more things under the text
		on-paste:	none								;-- function called to insert the text of the clipboard
	]

	make-pane: func [
		"Returns a new pane, with its faces"
		spec	[block!]
		return: [object!]
		/local pane
	][
		pane: make pane! spec
		pane/text: make string! 10'000
		pane/rows: copy [1]
		pane/runs: make block! 1000
		pane/brackets: make block! 200
		pane/undo-list: make block! 100
		pane/redo-list: make block! 100
		pane/commands: make block! 2000
		pane/on-paste: :paste-text
		pane/face: make face! [
			type: 'base
			offset: 0x0
			size: 100x100
			color: card-color
			flags: [all-over focusable]
		]
		pane/face/options: copy [cursor: I-beam ground: card-color]
		pane/face/extra: pane
		pane/face/actors: pane-actors
		pane/caret-face: make face! compose/deep [
			type: 'base
			size: 2x20
			color: caret-color
			enabled?: no
			visible?: no
			options: [caret: (pane/face)]
			actors: caret-actors
		]
		pane/caret-face/extra: pane
		pane
	]

	;-- Measures

	set-font: function [pane [object!]][
		pane/face/font: theme/fonts/code
		box: kit/measure "MMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM" theme/fonts/code
		pane/cell: as-point2D box/x / 50 to integer! box/y * 1.28 + 0.5
		pane/caret-face/size: as-pair 2 pane/cell/y - 2
	]

	get-room: func ["Size of the area that shows the text" pane [object!] return: [point2D!]][
		as-point2D
			pane/size/x - pane/gutter - (2 * pane/padding/x)
			pane/size/y - (2 * pane/padding/y)
	]

	get-extent: func ["Size of the whole text" pane [object!] return: [point2D!]][
		as-point2D pane/width * pane/cell/x + 4 (length? pane/rows) * pane/cell/y	;-- 4: room for the caret
	]

	resize: function [pane [object!] size [pair! point2D!]][
		pane/size: to pair! size
		pane/face/size: pane/size
		room: get-room pane
		if pane/wrap? [
			columns: max 20 to integer! room/x / pane/cell/x
			if columns <> pane/columns [
				pane/columns: columns
				split-rows pane 1
			]
		]
		limit-shift pane
	]

	;-- Rows

	split-rows: function [
		"Finds the rows again from the one that has this position"
		pane	 [object!]
		position [integer!]
	][
		rows: pane/rows
		either position = 1 [clear next rows][clear skip rows find-row pane position]
		text: at pane/text last rows
		while [not tail? text][
			end: any [find text #"^/" tail text]
			if all [pane/wrap? pane/columns < offset? text end][
				count: measure-text copy/part text end 0
				if count > pane/columns [
					cut: skip-columns text end pane/columns
					append rows index? cut
					text: cut
					continue
				]
			]
			if tail? end [break]
			text: next end
			append rows index? text
		]
	]

	measure-width: function ["Finds the longest row" pane [object!]][
		longest: 0
		rows: pane/rows
		forall rows [
			count: (any [rows/2 2 + length? pane/text]) - rows/1 - 1	;-- without the end of the line
			longest: max longest measure-text copy/part at pane/text rows/1 count 0
		]
		pane/width: longest
	]

	find-row: function [
		"Number of the row that has this position"
		pane	 [object!]
		position [integer!]
		return:  [integer!]
	][
		rows: pane/rows
		low: 1
		high: length? rows
		while [low < high][
			middle: to integer! low + high + 1 / 2
			either position < rows/:middle [high: middle - 1][low: middle]
		]
		low
	]

	get-row-end: func [									;-- position after its last character
		pane	[object!]
		row		[integer!]
		return: [integer!]
		/local next-start
	][
		next-start: pick pane/rows row + 1
		case [
			none? next-start						  [1 + length? pane/text]
			#"^/" = pick pane/text next-start - 1	  [next-start - 1]
			true									  [next-start]
		]
	]

	;-- Columns

	measure-text: function [
		"Column that follows a text without line breaks"
		text	[string!]
		column	[integer!]								;-- where it starts
		return: [integer!]
	][
		unless find text special [return column + length? text]
		parse text [
			any [
				  #"^-" (column: column + tab-size - (column % tab-size))
				| wide  (column: column + 2)
				| skip  (column: column + 1)
			]
		]
		column
	]

	skip-columns: function [
		"Returns the text after this number of columns"
		text	[string!]
		end		[string!]
		count	[number!]
		return: [string!]
	][
		column: 0
		while [text <> end][
			after: measure-text copy/part text 1 column
			if after > count [break]
			column: after
			text: next text
		]
		text
	]

	get-place: function [
		"Column and row of a position"
		pane	 [object!]
		position [integer!]
		return:  [pair!]
	][
		row: find-row pane position
		start: pane/rows/:row
		as-pair measure-text copy/part at pane/text start position - start 0 row
	]

	find-position: function [
		"Position at a column and a row"
		pane	[object!]
		column	[number!]
		row		[integer!]
		return: [integer!]
	][
		row: max 1 min row length? pane/rows
		start: at pane/text pane/rows/:row
		end: at pane/text get-row-end pane row
		index? skip-columns start end column + 0.5
	]

	find-position-at: function [
		"Position under a point of the face"
		pane	[object!]
		point	[pair! point2D!]
		return: [integer!]
	][
		row: 1 + to integer! (max 0 point/y - pane/padding/y + pane/shift/y) / pane/cell/y
		if row > length? pane/rows [return 1 + length? pane/text]
		find-position pane (point/x - pane/gutter - pane/padding/x + pane/shift/x) / pane/cell/x row
	]

	;-- Scrolling

	limit-shift: function [pane [object!]][
		room: get-room pane
		extent: get-extent pane
		pane/shift: as-pair
			either pane/wrap? [0][max 0 min pane/shift/x extent/x - room/x]
			max 0 min pane/shift/y extent/y - room/y
	]

	scroll-by: func [pane [object!] distance [pair! point2D!]][
		pane/shift: as-pair pane/shift/x + distance/x pane/shift/y + distance/y
		limit-shift pane
		paint pane
	]

	show-caret: function ["Scrolls until the caret can be seen" pane [object!]][
		room: get-room pane
		place: get-place pane pane/caret
		y: place/y - 1 * pane/cell/y
		case [
			y < pane/shift/y						 [pane/shift/y: to integer! y]
			y + pane/cell/y > (pane/shift/y + room/y) [pane/shift/y: to integer! y + pane/cell/y - room/y]
		]
		unless pane/wrap? [
			x: place/x * pane/cell/x
			case [
				x < pane/shift/x				[pane/shift/x: max 0 to integer! x - (4 * pane/cell/x)]
				x > (pane/shift/x + room/x - 4) [pane/shift/x: to integer! x - room/x + (4 * pane/cell/x)]
			]
		]
		limit-shift pane
	]

	get-thumb: function [
		"Start and length of the moving part of a scroll bar, or none"
		pane	[object!]
		axis	[word!]									;-- 'x or 'y
		return: [pair! none!]
	][
		room: get-room pane
		extent: get-extent pane
		if extent/:axis <= room/:axis [return none]
		track: pane/size/:axis - 8
		long: max 28 track * room/:axis / extent/:axis
		as-pair 4 + (track - long * pane/shift/:axis / (extent/:axis - room/:axis)) long
	]

	drag-thumb: function [pane [object!] axis [word!] place [number!]][
		if thumb: get-thumb pane axis [
			room: get-room pane
			extent: get-extent pane
			track: pane/size/:axis - 8 - thumb/y
			pane/shift/:axis: to integer! (place - pane/grip - 4) * (extent/:axis - room/:axis) / track
			limit-shift pane
			paint pane
		]
	]

	;-- Painting

	paint: function ["Fills the Draw block with what can be seen" pane [object!]][
		commands: pane/commands
		modify commands 'owned none						;-- a single refresh, at the end
		clear commands
		cell: pane/cell
		origin: pane/padding - pane/shift
		origin/x: origin/x + pane/gutter
		first-row: min length? pane/rows 1 + to integer! pane/shift/y / cell/y
		last-row: min length? pane/rows first-row + to integer! pane/size/y / cell/y
		append commands [font code-font line-width 1 pen off]
		commands/2: theme/fonts/code

		if :pane/on-paint [pane/on-paint pane origin first-row last-row]
		paint-selection pane origin first-row last-row
		run: find-run pane pane/rows/:first-row
		row: first-row
		while [row <= last-row][
			run: paint-row pane run row origin/x row - 1 * cell/y + origin/y
			row: row + 1
		]
		if pane/gutter > 0 [paint-numbers pane first-row last-row origin/y]
		paint-bars pane
		pane/face/draw: commands
		place-caret pane
	]

	find-run: function [								;-- the first colored part that ends after a position
		pane	 [object!]
		position [integer!]
		return:  [block!]
	][
		runs: pane/runs
		low: 0
		high: (length? runs) / 3
		while [low < high][
			middle: to integer! low + high / 2
			either (pick runs middle * 3 + 2) <= position [low: middle + 1][high: middle]
		]
		skip runs low * 3
	]

	paint-row: function [
		"Paints a row of text, and returns the first colored part that ends after it"
		pane	[object!]
		run		[block!]
		row		[integer!]
		x		[number!]
		y		[number!]
		return: [block!]
	][
		text: pane/text
		from: pane/rows/:row
		end: get-row-end pane row
		column: 0
		while [from < end][
			while [all [not tail? run run/2 <= from]][run: skip run 3]
			either any [tail? run run/1 >= end][
				to: end
				color: 'text-ink
			][
				either run/1 > from [
					to: run/1
					color: 'text-ink
				][
					to: min run/2 end
					color: run/3
				]
			]
			column: paint-text pane copy/part at text from to - from color column x y
			from: to
		]
		run
	]

	paint-text: function [
		"Paints a text of one color, and returns the column that follows it"
		pane	[object!]
		text	[string!]
		color	[word!]
		column	[integer!]
		x		[number!]
		y		[number!]
		return: [integer!]
	][
		commands: pane/commands
		width: pane/cell/x
		append commands 'pen
		append commands color
		either find text special [
			until [
				either stop: find text special [
					if stop <> text [
						append commands 'text
						append commands as-point2D column * width + x y
						append commands part: copy/part text stop
						column: column + length? part
					]
					char: copy/part stop 1
					unless char = "^-" [
						append commands 'text
						append commands as-point2D column * width + x y
						append commands char
					]
					column: measure-text char column
					text: next stop
				][
					append commands 'text
					append commands as-point2D column * width + x y
					append commands text: copy text
					column: column + length? text
					text: tail text
				]
				tail? text
			]
			column
		][
			append commands 'text
			append commands as-point2D column * width + x y
			append commands text
			column + length? text
		]
	]

	paint-selection: function [pane [object!] origin [pair! point2D!] first-row [integer!] last-row [integer!]][
		if pane/caret = pane/anchor [exit]
		from: min pane/caret pane/anchor
		to: max pane/caret pane/anchor
		start: find-row pane from
		stop: find-row pane to
		append commands: pane/commands [fill-pen selection-color]
		row: max start first-row
		while [row <= min stop last-row][
			base: at pane/text pane/rows/:row
			left: either row = start [measure-text copy/part base from - pane/rows/:row 0][0]
			right: either row = stop [
				measure-text copy/part base to - pane/rows/:row 0
			][
				1 + measure-text copy/part base at pane/text get-row-end pane row 0
			]
			y: row - 1 * pane/cell/y + origin/y
			append commands 'box
			append commands as-point2D left * pane/cell/x + origin/x y
			append commands as-point2D right * pane/cell/x + origin/x y + pane/cell/y
			row: row + 1
		]
	]

	paint-numbers: function [pane [object!] first-row [integer!] last-row [integer!] y [number!]][
		commands: pane/commands
		append commands compose [pen off fill-pen card-color box 0x0 (as-pair pane/gutter pane/size/y)]
		current: find-row pane pane/caret
		row: first-row
		while [row <= last-row][
			number: form row
			append commands 'pen
			append commands pick [card-ink number-ink] row = current
			append commands 'text
			append commands as-point2D
				pane/gutter - 6 - ((length? number) * pane/cell/x)
				row - 1 * pane/cell/y + y
			append commands number
			row: row + 1
		]
	]

	paint-bars: function [pane [object!]][
		append pane/commands [pen off fill-pen]
		append pane/commands pick [grip-lit grip-color] to logic! any [pane/bar-lit? find [bar low-bar] pane/dragging]
		if thumb: get-thumb pane 'y [
			append pane/commands compose [
				box (as-pair pane/size/x - 9 thumb/x) (as-pair pane/size/x - 3 thumb/x + thumb/y) 3
			]
		]
		unless pane/wrap? [
			if thumb: get-thumb pane 'x [
				append pane/commands compose [
					box (as-pair thumb/x pane/size/y - 9) (as-pair thumb/x + thumb/y pane/size/y - 3) 3
				]
			]
		]
	]

	place-caret: function [pane [object!]][
		place: get-place pane pane/caret
		x: place/x * pane/cell/x + pane/gutter + pane/padding/x - pane/shift/x
		y: place/y - 1 * pane/cell/y + pane/padding/y - pane/shift/y
		caret: pane/caret-face
		visible?: to logic! all [
			pane/focused?
			pane/face/visible?
			x >= pane/gutter
			x < pane/size/x
			y > (0 - pane/cell/y)
			y < pane/size/y
		]
		caret/offset: pane/face/offset + as-pair x y + 1
		if caret/visible? <> visible? [caret/visible?: visible?]
		caret/rate: either visible? [caret/color: caret-color 2][none]
	]

	;-- Editing

	has-selection?: func [pane [object!] return: [logic!]][pane/caret <> pane/anchor]

	get-selection: func [pane [object!] return: [string!]][
		copy/part at pane/text pane/caret at pane/text pane/anchor
	]

	move-caret: function [
		pane	 [object!]
		position [integer!]
		extend?	 [logic!]								;-- keeps the other end of the selection
		/aimed											;-- keeps the column of the moves up and down
	][
		pane/caret: max 1 min position 1 + length? pane/text
		unless extend? [pane/anchor: pane/caret]
		unless aimed [pane/aim: none]
		show-caret pane
		paint pane
	]

	replace-part: function [
		"Changes a part of the text, without a record"
		pane	[object!]
		from	[integer!]
		count	[integer!]
		new		[string!]
	][
		change/part at pane/text from new count
		split-rows pane from
		unless pane/wrap? [measure-width pane]
	]

	edit: function [
		"Replaces a part of the text by another one, as the user asks it"
		pane	[object!]
		from	[integer!]
		count	[integer!]
		new		[string!]
	][
		if from < pane/first-free [exit]
		old: copy/part at pane/text from count
		if all [empty? old empty? new][exit]
		record: skip tail pane/undo-list -3
		either all [									;-- the characters of a word are undone together
			1 = length? new
			zero? count
			find word-char new/1
			record/1
			empty? record/2
			record/1 + (length? record/3) = from
			find word-char last record/3
		][
			append record/3 new
		][
			repend pane/undo-list [from old copy new]
			if 600 < length? pane/undo-list [remove/part pane/undo-list 30]
		]
		clear pane/redo-list
		replace-part pane from count new
		pane/caret: pane/anchor: from + length? new
		finish-edit pane
	]

	finish-edit: func [pane [object!]][
		pane/aim: none
		if :pane/on-edit [pane/on-edit pane]
		show-caret pane
		paint pane
	]

	insert-text: function ["Replaces the selection, or its part that can change" pane [object!] new [string!]][
		start: min pane/caret pane/anchor
		stop: max pane/caret pane/anchor
		if start < pane/first-free [
			start: pane/first-free
			if stop <= start [start: stop: 1 + length? pane/text]
		]
		edit pane start stop - start new
	]

	step-back: function [
		"Undoes or redoes a change"
		pane	 [object!]
		changes	 [block!]
		reversed [block!]								;-- receives the opposite change
		/local position old new
	][
		if empty? changes [exit]
		set [position old new] take/part/last changes 3
		repend reversed [position new old]
		replace-part pane position length? new old
		pane/caret: pane/anchor: position + length? old
		finish-edit pane
	]

	find-word-end: function [pane [object!] position [integer!] return: [integer!]][
		parse at pane/text position [any [not word-char skip] any word-char position:]
		index? position
	]

	find-word-start: function [pane [object!] position [integer!] return: [integer!]][
		text: at pane/text position
		while [all [not head? text not find word-char text/-1]][text: back text]
		while [all [not head? text find word-char text/-1]][text: back text]
		index? text
	]

	select-word: function [pane [object!] position [integer!]][
		text: at pane/text position
		either find word-char any [text/1 #" "][
			from: text
			while [all [not head? from find word-char from/-1]][from: back from]
			pane/anchor: index? from
			pane/caret: find-word-end pane position
		][
			pane/anchor: position
			pane/caret: min position + 1 1 + length? pane/text
		]
		paint pane
	]

	delete-text: function [
		"Removes the selection, or a character, or a word"
		pane	[object!]
		back?	[logic!]
		word?	[logic!]
	][
		either has-selection? pane [
			insert-text pane ""
		][
			from: pane/caret
			to: case [
				all [back? word?] [find-word-start pane from]
				back?			  [from - 1]
				word?			  [find-word-end pane from]
				true			  [from + 1]
			]
			to: max pane/first-free min to 1 + length? pane/text
			if from <> to [edit pane min from to absolute from - to ""]
		]
	]

	move-by-rows: function [pane [object!] count [integer!] extend? [logic!]][
		place: get-place pane pane/caret
		pane/aim: any [pane/aim place/x]
		row: place/y + count
		position: case [
			row < 1					  [1]
			row > length? pane/rows	  [1 + length? pane/text]
			true					  [find-position pane pane/aim - 0.5 row]
		]
		move-caret/aimed pane position extend?
	]

	find-row-start: function [							;-- after the spaces, or before them if the caret is already there
		pane	[object!]
		return: [integer!]
	][
		row: find-row pane pane/caret
		start: at pane/text pane/rows/:row
		parse start [any [#" " | #"^-"] inner:]
		either pane/caret = index? inner [index? start][index? inner]
	]

	copy-text: func [pane [object!]][
		if has-selection? pane [write-clipboard get-selection pane]
	]

	cut-text: func [pane [object!]][
		if has-selection? pane [
			write-clipboard get-selection pane
			insert-text pane ""
		]
	]

	get-clipboard: function [
		"Returns the text of the clipboard, if there is one"
		return: [string! none!]
	][
		text: read-clipboard
		case [
			string? text [replace/all text crlf lf]
			text = false [
				console/print-text/with
					pick [
						"The browser has not given the clipboard to this page. Ctrl+V, or Cmd+V, needs no permission."
						"Another program is using the clipboard. Please try again."
					] try-red-bridge/page?
					yes 'comment-ink
				none
			]
		]
	]

	paste-text: function [pane [object!]][
		if text: get-clipboard [insert-text pane text]
	]

	select-text: func ["Selects the whole text" pane [object!]][
		pane/anchor: 1
		pane/caret: 1 + length? pane/text
		paint pane
	]

	press-key: function [
		"Keys that have the same effect in all the panes"
		pane	[object!]
		event	[event!]
		return: [logic!]								;-- NO if the key is not one of them
	][
		key: event/key
		shift?: to logic! event/shift?
		ctrl?: to logic! event/ctrl?
		if find event/flags 'command [					;-- keyboard of a Mac
			key: switch/default key [
				#"a" [#"^A"] #"c" [#"^C"] #"v" [#"^V"] #"x" [#"^X"] #"y" [#"^Y"] #"z" [either shift? [#"^Y"][#"^Z"]]
			][key]
		]
		page: max 1 to integer! pane/size/y / pane/cell/y - 2
		switch/default key [
			left	  [
				either all [has-selection? pane not shift?][
					move-caret pane min pane/caret pane/anchor no
				][
					move-caret pane either ctrl? [find-word-start pane pane/caret][pane/caret - 1] shift?
				]
			]
			right	  [
				either all [has-selection? pane not shift?][
					move-caret pane max pane/caret pane/anchor no
				][
					move-caret pane either ctrl? [find-word-end pane pane/caret][pane/caret + 1] shift?
				]
			]
			up		  [move-by-rows pane -1 shift?]
			down	  [move-by-rows pane 1 shift?]
			page-up	  [move-by-rows pane negate page shift?]
			page-down [move-by-rows pane page shift?]
			home	  [move-caret pane either ctrl? [1][find-row-start pane] shift?]
			end		  [move-caret pane either ctrl? [1 + length? pane/text][get-row-end pane find-row pane pane/caret] shift?]
			delete	  [either shift? [cut-text pane][delete-text pane no ctrl?]]
			insert	  [case [shift? [pane/on-paste pane] ctrl? [copy-text pane]]]
			#"^H"	  [delete-text pane yes ctrl?]
			#"^~"	  [delete-text pane yes yes]
			#"^A"	  [select-text pane]
			#"^C"	  [copy-text pane]
			#"^X"	  [cut-text pane]
			#"^V"	  [pane/on-paste pane]
			#"^Z"	  [either shift? [step-back pane pane/redo-list pane/undo-list][step-back pane pane/undo-list pane/redo-list]]
			#"^Y"	  [step-back pane pane/redo-list pane/undo-list]
		][
			either all [char? key key >= #" " not find event/flags 'command][
				insert-text pane form key
			][
				return no
			]
		]
		yes
	]

	take-focus: func [pane [object!]][
		set-focus pane/face
		pane/focused?: yes
		place-caret pane
	]

	lose-focus: func [pane [object!]][
		pane/focused?: no
		place-caret pane
	]

	;-- Mouse

	find-bar: function [								;-- the scroll bar under a point
		pane	[object!]
		point	[pair! point2D!]
		return: [word! none!]
	][
		case [
			all [point/x > (pane/size/x - bar-width) get-thumb pane 'y] ['bar]
			all [not pane/wrap? point/y > (pane/size/y - bar-width) get-thumb pane 'x] ['low-bar]
		]
	]

	press-bar: function [pane [object!] bar [word!] point [pair! point2D!]][
		axis: pick [y x] bar = 'bar
		thumb: get-thumb pane axis
		place: point/:axis
		pane/dragging: bar
		pane/grip: place - thumb/x
		unless all [pane/grip >= 0 pane/grip < thumb/y][	;-- outside of the moving part: it comes there
			pane/grip: thumb/y / 2
			drag-thumb pane axis place
		]
		paint pane
	]

	pane-actors: object [
		on-down: func [face [object!] event [event!] /local pane bar][
			pane: face/extra
			if theme/touch? [
				pane/dragging: 'finger
				pane/grip: event/offset
				pane/moved?: no
				pane/pressed: now/precise
				exit
			]
			activate-pane pane
			either bar: find-bar pane event/offset [press-bar pane bar event/offset][
				pane/dragging: 'text
				move-caret pane find-position-at pane event/offset to logic! event/shift?
			]
		]
		on-dbl-click: func [face [object!] event [event!] /local pane][
			pane: face/extra
			unless find-bar pane event/offset [
				pane/dragging: none
				select-word pane find-position-at pane event/offset
			]
		]
		on-over: func [face [object!] event [event!] /local pane lit?][
			pane: face/extra
			switch/default pane/dragging [
				text	[
					either event/down? [
						move-caret pane find-position-at pane event/offset yes
					][
						pane/dragging: none
					]
				]
				bar		[drag-thumb pane 'y event/offset/y]
				low-bar [drag-thumb pane 'x event/offset/x]
				finger	[
					if any [pane/moved? 8 < distance? pane/grip event/offset][
						pane/moved?: yes
						scroll-by pane pane/grip - event/offset
						pane/grip: event/offset
					]
				]
			][
				lit?: to logic! all [not event/away? find-bar pane event/offset]
				if lit? <> pane/bar-lit? [
					pane/bar-lit?: lit?
					face/options/cursor: pick [arrow I-beam] lit?
					paint pane
				]
			]
		]
		on-up: func [face [object!] event [event!] /local pane][
			pane: face/extra
			if all [
				pane/dragging = 'finger
				not pane/moved?
				0.4 > to float! difference now/precise pane/pressed	;-- else the menu opens
			][
				activate-pane pane
				move-caret pane find-position-at pane event/offset no
			]
			if pane/dragging [
				pane/dragging: none
				paint pane
			]
		]
		on-alt-down: func [face [object!] event [event!] /local pane position][	;-- the menu opens then
			pane: face/extra
			unless theme/touch? [activate-pane pane]
			position: find-position-at pane event/offset
			if any [position < min pane/caret pane/anchor position > max pane/caret pane/anchor][
				move-caret pane position no
			]
		]
		on-menu: func [face [object!] event [event!] /local pane][
			pane: face/extra
			switch event/picked [
				cut		   [cut-text pane]
				copy	   [copy-text pane]
				paste	   [pane/on-paste pane]
				select-all [select-text pane]
			]
		]
		on-wheel: func [face [object!] event [event!] /local pane distance][
			pane: face/extra
			distance: event/picked * -3 * pane/cell/y
			scroll-by pane either event/shift? [as-point2D distance 0][as-point2D 0 distance]
		]
	]

	caret-actors: object [
		on-time: func [face [object!] event [event!]][
			face/color: either face/color = clear-color [caret-color][clear-color]
		]
	]

	panes: make block! 4								;-- the ones that have the keyboard

	catch-tab: function [
		"Gives the Tab key to a pane, View would move the focus"
		event	[event!]
		return: [word! none!]							;-- 'STOP if the event has been used
	][
		if all [event/type = 'key-down event/key = #"^-"][
			foreach pane panes [
				if same? pane/face event/face [
					pane/face/actors/on-key pane/face event
					return 'stop
				]
			]
		]
		none
	]

	activate-pane: function ["Gives the keyboard to a pane" pane [object!]][
		foreach other panes [
			if all [other/focused? not same? other pane][lose-focus other]
		]
		take-focus pane
	]
] theme/colors
