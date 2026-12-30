Red [
	Title:   "Code editor of the page"
	File:	 %editor.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

editor: context bind [
	card:	   none
	pane:	   none
	run:	   none										;-- its buttons
	reset:	   none
	file:	   %untitled.red
	original:  ""										;-- text of the script before the changes of the user
	on-run:	   none										;-- function called to run the script
	on-reset:  none

	start: func [parent [object!]][
		card: kit/make-card [title: "" icon: 'code]
		pane: text-pane/make-pane []
		pane/on-edit: :color-code
		pane/on-paint: :paint-marks
		pane/face/menu: ["Cut" cut "Copy" copy "Paste" paste --- "Select all" select-all]
		pane/face/actors: make text-pane/pane-actors [
			on-key: func [face [object!] event [event!]][press-key event]
			on-key-down: func [face [object!] event [event!]][
				if event/key = 'F5 [
					on-run
					'stop								;-- the browser would load the page again
				]
			]
		]
		run: kit/make-button [look: 'main ground: 'title-color text: "Run" icon: 'run height: 30 action: does [on-run]]
		reset: kit/make-button [ground: 'title-color text: "Reset" icon: 'reset height: 30 action: does [on-reset]]
		reset/face/visible?: no
		append parent/pane reduce [card/face pane/face pane/caret-face run/face reset/face]
		append text-pane/panes pane
	]

	show-card: func ["Shows or hides the editor" visible? [logic!]][
		kit/show-faces reduce [card/face pane/face run/face] visible?
		reset/face/visible?: to logic! all [visible? changed?]
		text-pane/place-caret pane
	]

	place: function ["Puts the editor in an area" offset [pair!] size [pair!]][
		kit/place-card card offset size
		pane/face/offset: offset + as-pair 1 kit/card-bar + 2
		text-pane/resize pane size - as-pair 2 kit/card-bar + 2 + kit/card-radius
		text-pane/paint pane
		place-buttons
	]

	place-buttons: func [][
		kit/place-buttons reduce [run reset] card/offset + as-pair card/size/x - 8 kit/card-bar / 2 -8
	]

	show-state: function ["Updates the title and the buttons"][
		kit/set-title card rejoin [form file either changed? [" *"][""]]
		visible?: to logic! all [pane/face/visible? changed?]
		if reset/face/visible? <> visible? [
			reset/face/visible?: visible?
			place-buttons
		]
	]

	set-code: func ["Shows a script" name [file!] text [string!] source [string!]][
		file: name
		original: source
		append clear pane/text text
		clear pane/undo-list
		clear pane/redo-list
		pane/caret: pane/anchor: 1
		pane/shift: 0x0
		text-pane/split-rows pane 1
		text-pane/measure-width pane
		color-code pane
		text-pane/paint pane
		show-state
	]

	get-code: func [return: [string!]][copy pane/text]

	add-header: function [
		"Writes the header that a script needs, if there is none"
		return: [logic!]								;-- a header was added
	][
		blank: charset " ^-^/"
		if parse/case pane/text [to ["Red" opt "/System" any blank #"["] to end][return no]	;-- the rule of DO
		header: "Red []^/^/"
		caret: pane/caret + length? header
		text-pane/edit pane 1 0 header
		text-pane/move-caret pane caret no
		yes
	]

	changed?: func [return: [logic!]][not strict-equal? pane/text original]

	color-code: function [pane [object!]][
		digits: length? form length? pane/rows
		pane/gutter: to integer! (max 2 digits) + 2 * pane/cell/x + 4
		highlighter/color-text pane/text clear pane/runs clear pane/brackets
		show-state
	]

	;-- Marks under the text

	paint-marks: function [pane [object!] origin [pair! point2D!] first-row [integer!] last-row [integer!]][
		unless text-pane/has-selection? pane [
			row: text-pane/find-row pane pane/caret
			y: row - 1 * pane/cell/y + origin/y
			append pane/commands compose [
				fill-pen row-color box (as-point2D pane/gutter y) (as-point2D pane/size/x y + pane/cell/y)
			]
		]
		if pair: find-pair pane [
			append pane/commands [fill-pen pair-color]
			foreach position pair [
				place: text-pane/get-place pane position
				point: origin + as-point2D place/x * pane/cell/x place/y - 1 * pane/cell/y
				append pane/commands compose [box (point) (point + pane/cell) 2]
			]
		]
	]

	find-pair: function [
		"Positions of the bracket next to the caret, and of the one that matches it"
		pane	[object!]
		return: [block! none!]
	][
		marks: pane/brackets
		here: any [
			find/skip marks pane/caret 2
			find/skip marks pane/caret - 1 2
		]
		unless here [return none]
		step: pick [2 -2] to logic! find "[(" here/2
		depth: 0
		mark: here
		forever [
			depth: depth + pick [1 -1] to logic! find "[(" mark/2
			if zero? depth [return reduce [here/1 mark/1]]
			if all [step < 0 head? mark][return none]
			mark: skip mark step
			if tail? mark [return none]
		]
	]

	;-- Keys

	press-key: function [event [event!]][
		key: event/key
		case [
			key = #"^/" [on-run]							;-- Ctrl+Enter
			all [key = #"^M" find event/flags 'command][on-run]
			key = #"^M" [break-line]
			key = #"^-" [
				case [
					event/shift?				  [indent-rows -1]
					text-pane/has-selection? pane [indent-rows 1]
					true						  [text-pane/insert-text pane "^-"]
				]
			]
			all [find [#"]" #")"] key][close-bracket key]
			true		[text-pane/press-key pane event]
		]
	]

	break-line: function ["Starts a line with the indentation of the current one, or one more after a bracket"][
		row: text-pane/find-row pane pane/caret
		start: at pane/text pane/rows/:row
		caret: at pane/text pane/caret
		parse start [copy tabs any [#"^-" | #" "]]
		if (length? tabs) > offset? start caret [tabs: copy/part start caret]
		before: trim/tail copy/part start caret
		new: rejoin [lf tabs]
		if find "[({" any [last before #" "] [
			append new tab
			if find "])}" any [caret/1 #" "] [
				text-pane/insert-text pane rejoin [new lf tabs]
				text-pane/move-caret pane pane/caret - 1 - length? tabs no
				exit
			]
		]
		text-pane/insert-text pane new
	]

	close-bracket: function ["Moves a bracket back when it comes first on its line" key [char!]][
		row: text-pane/find-row pane pane/caret
		start: at pane/text pane/rows/:row
		caret: at pane/text pane/caret
		text-pane/insert-text pane form key
		all [
			start <> caret
			parse copy/part start caret [any #" " some #"^-"]
			position: index? caret
			all [
				found: find-pair pane
				opening: text-pane/find-row pane found/2
				opening <> row
				parse at pane/text pane/rows/:opening [copy tabs any [#"^-" | #" "] to end]
				text-pane/edit pane pane/rows/:row position - pane/rows/:row tabs
				text-pane/move-caret pane pane/caret + 1 no
			]
		]
	]

	indent-rows: function ["Moves the selected lines" step [integer!]][
		first-row: text-pane/find-row pane min pane/caret pane/anchor
		last-row: text-pane/find-row pane max pane/caret pane/anchor
		from: pane/rows/:first-row
		end: text-pane/get-row-end pane last-row
		lines: split copy/part at pane/text from end - from #"^/"
		foreach line lines [
			either step > 0 [
				unless empty? line [insert line tab]
			][
				case [
					#"^-" = line/1		 [remove line]
					find/match line "    " [remove/part line 4]
				]
			]
		]
		new: make string! end - from + 100
		foreach line lines [repend new [line lf]]
		remove back tail new
		text-pane/edit pane from end - from new
		pane/anchor: from
		pane/caret: from + length? new
		text-pane/paint pane
	]
] theme/colors
