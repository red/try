Red [
	Title:   "Tutorials"
	File:	 %lessons.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		The tutorials are written with a dialect of a few words, see %tutorials/tour/first-steps.red. The first page
		shows the chapters of the tour, and the one for the language that the user knows. A click on a chapter shows its
		lessons. A lesson is a series of steps.
	}
]

lessons: context bind [
	chapter!: object [
		track:	 none									;-- 'common for the tour, or the name of a language
		icon:	 none
		title:	 none
		about:	 none
		lessons: none
		row:	 none
	]

	lesson!: object [
		chapter: none
		title:	 none
		about:	 none
		key:	 none									;-- its name in the list of the finished lessons
		steps:	 none									;-- the start of each step in the description
		row:	 none									;-- made when the chapter is opened
	]

	chapters:	 make block! 15
	entries:	 make block! 170						;-- all the lessons
	opened:		 none									;-- the chapter that shows its lessons
	tracks:		 [javascript "JavaScript" python "Python" php "PHP" java "Java" kung-fu "Kung Fu"]
	track:		 none									;-- the language that the user knows
	current:	 none									;-- the lesson on the page, none: the list
	step:		 1
	done:		 none									;-- keys of the finished lessons
	done-file:	 %try-red-lessons.txt
	index:		 none									;-- document with the list of the lessons
	page:		 none									;-- document with a step
	to-list:	 none									;-- buttons
	to-previous: none
	to-next:	 none
	dots:		 none									;-- face with the progress in the lesson
	on-code:	 none									;-- function called to show a code in the editor, and what RESET gives
	shown-code:	 none									;-- code of the current step
	edited-code: none									;-- the same with the changes of the user, while another page is shown
	file:		 %lesson.red
	advice:		 {Short lessons, with code to run at each step. Start with what you know: *I know...*}
	tour-advice: none									;-- text under the title of the tour
	foot-height: 58

	;-- Dialect of the tutorials

	load-lessons: function [
		"Adds chapters and their lessons from a description"
		name	[word!]									;-- of the track
		spec	[block!]
		/local icon title about steps
	][
		parse spec [
			any [
				'chapter set icon word! set title string! set about string! (
					append chapters make chapter! compose [
						track: (to lit-word! name)
						icon: (to lit-word! icon)
						title: (title)
						about: (about)
						lessons: make block! 24
					]
				)
				| 'lesson set title string! set about string! set steps block! (
					append entries make lesson! compose/only [
						chapter: last chapters
						title: (title)
						about: (about)
						key: (rejoin [name "/" title])
						steps: (split-steps steps)
					]
					append select last chapters 'lessons last entries
				)
			]
		]
	]

	split-steps: function [
		"Returns the start of each step"
		spec	[block!]
		return: [block!]
	][
		steps: make block! 12
		parse spec [any [mark: 'step (append/only steps mark) | skip]]
		steps
	]

	make-items: function [
		"Makes what a step shows"
		spec	[block!]
		return: [block!]
		/local title value language
	][
		parse spec [
			'step set title string! (
				items: reduce [
					document/make-text uppercase copy current/title theme/fonts/small 0
					document/make-text title theme/fonts/heading 2
				]
			)
			any [
				  set value string!		   (append items document/make-text value theme/fonts/body 12)
				| 'try set value string!   (append items document/make-code value)
				| 'code string!			   (append items document/make-button-item make-run-button)
				| 'in set language string! set value string!
				  (append items document/make-foreign-code language value)
				| 'task set value string!  (append items document/make-task value)
			]
		]
		items
	]

	find-code: function [
		"Returns the code of a step, or the one of a previous step"
		number	[integer!]
		return: [string!]
		/local code
	][
		loop number [
			parse current/steps/:number ['step string! any [ahead 'step break | 'code set code string! | skip]]
			if code [return code]
			number: number - 1
		]
		empty-code
	]

	make-run-button: func [return: [object!]][
		kit/make-button [look: 'plain text: "Run the code of the editor" icon: 'run action: does [pages/run-script]]
	]

	empty-code: {Red [Title: "My notes"]

; This lesson only needs the console.
; You can write what you like here, and run it.
}

	;-- List of the lessons

	start: function [parent [object!]][
		set 'done kit/load-kept done-file
		set 'index document/make-document parent
		set 'page document/make-document parent
		set 'to-list kit/make-button [
			look: 'link
			text: "All lessons"
			icon: 'back
			height: 30
			padding: 8
			action: does [show-list]
		]
		set 'to-previous kit/make-button [look: 'plain text: "Back" icon: 'back action: does [show-step step - 1]]
		set 'to-next kit/make-button [
			look: 'main
			text: "Next"
			icon: 'next
			icon-last?: yes
			width: 96
			action: does [show-step step + 1]
		]
		set 'dots make face! [
			type: 'base
			size: 200x16
			offset: 0x0
			color: page-color
			options: [ground: page-color]
			enabled?: no
		]
		append parent/pane reduce [dots to-list/face to-previous/face to-next/face]
		foreach chapter chapters [chapter/row: make-chapter-row chapter]
		set 'opened any [find-chapter first chapters]
		set [count total] 0
		foreach chapter chapters [
			if chapter/track = 'common [
				count: count + 1
				total: total + length? chapter/lessons
			]
		]
		set 'tour-advice rejoin [total " lessons in " count " chapters"]
		fill-list
	]

	make-chapter-row: function [chapter [object!] return: [object!]][
		row: document/make-row compose [
			title: (chapter/title)
			about: (chapter/about)
			picture: make block! 30
			aside: make block! 10
			look: 'plain
		]
		row/action: does compose [open-chapter (chapter)]
		row
	]

	make-lesson-row: function [lesson [object!] return: [object!]][
		row: document/make-row compose [title: (lesson/title) about: (lesson/about) picture: make block! 30]
		row/action: does compose [open-lesson (lesson)]
		row
	]

	count-finished: function [chapter [object!] return: [integer!]][
		count: 0
		foreach lesson chapter/lessons [if find done lesson/key [count: count + 1]]
		count
	]

	find-chapter: function ["Returns the first chapter of the list with something to do" return: [object! none!]][
		foreach name reduce [track 'common][
			foreach chapter chapters [
				if all [name = chapter/track (count-finished chapter) < length? chapter/lessons][return chapter]
			]
		]
		none
	]

	draw-chapter: function ["Shows what is finished in a chapter" chapter [object!]][
		row: chapter/row
		total: length? chapter/lessons
		finished: count-finished chapter
		append clear row/picture either finished = total [
			compose/only [
				pen off fill-pen main-fill circle 26x20 19
				pen main-ink fill-pen off translate 18x12 (art/icons/check)
			]
		][
			compose/only [
				line-width 3 fill-pen off pen line-color circle 26x20 18
				pen main-fill arc 26x20 18x18 -90 (360 * finished / total)
				pen accent (art/draw-chapter chapter/icon)
			]
		]
		text: either finished = 0 [rejoin [total " lessons"]][rejoin [finished " of " total]]
		size: kit/measure text theme/fonts/small
		append clear row/aside compose/only [
			font (theme/fonts/small) pen soft-ink text (as-pair -38 - size/x 12) (text)
			translate -30x12 (select art/icons pick [up down] same? chapter opened)
		]
	]

	draw-lesson: function [
		"Number of a lesson, or a mark if it is finished, on the line that links the lessons of a chapter"
		lesson [object!]
		number [integer!]
	][
		finished?: find done lesson/key
		last?: same? lesson last lesson/chapter/lessons
		append clear lesson/row/picture compose [
			line-width 2 pen (either finished? ['main-fill]['line-color])
			line 26x-8 (as-pair 26 pick [20 48] last?)
		]
		text: form number
		size: kit/measure text theme/fonts/title
		append lesson/row/picture either finished? [
			compose/only [
				pen off fill-pen main-fill circle 26x20 15
				pen main-ink fill-pen off translate 18x12 (art/icons/check)
			]
		][
			compose [
				line-width 1 pen plain-line fill-pen plain-fill circle 26x20 15
				font (theme/fonts/title) text (as-point2D 26 - (size/x / 2) 20 - (size/y / 2)) (text)
			]
		]
	]

	add-chapter: function [items [block!] chapter [object!]][
		draw-chapter chapter
		append items document/make-row-item chapter/row either chapter/track = 'common [8][16]
		if same? chapter opened [
			repeat number length? chapter/lessons [
				lesson: chapter/lessons/:number
				unless lesson/row [lesson/row: make-lesson-row lesson]
				draw-lesson lesson number
				append items document/make-row-item lesson/row 0
			]
		]
	]

	fill-list: function ["Makes the list again, at the same place"][
		items: reduce [
			document/make-text "Learn Red" theme/fonts/heading 0
			document/make-text advice theme/fonts/body 6
			make-tiles
		]
		if track = 'kung-fu [
			append items document/make-text {_"Show me."_ Then no warm-up for you: straight to the tour.} theme/fonts/body 14
		]
		foreach name reduce [track 'common][
			if name = 'common [
				repend items [
					document/make-text "The tour" theme/fonts/title 24
					document/make-text tour-advice theme/fonts/small 2
				]
			]
			foreach chapter chapters [
				if name = chapter/track [add-chapter items chapter]
			]
		]
		place: index/scroller/place
		document/set-items index items
		index/scroller/place: place
	]

	open-chapter: func ["Shows the lessons of a chapter, or hides them" chapter [object!]][
		opened: unless same? chapter opened [chapter]
		fill-list
		index/anchor: chapter/row/face					;-- the row stays under the mouse
		pages/arrange
		if opened [show-chapter]
	]

	show-chapter: function ["Scrolls until the lessons of the open chapter can be seen"][
		scroller: index/scroller
		row: select last opened/lessons 'row
		end: row/face/offset/y + 68
		kit/slide-to scroller min opened/row/face/offset/y - 12 max scroller/place end - scroller/face/size/y
	]

	;-- Tiles of the languages

	make-tiles: func [return: [object!] /local name label][
		make document/item! [
			faces: collect [foreach [name label] tracks [keep make-tile name label]]
			gap: 14
			fit: function [width [integer!] return: [integer!]][
				x: 0
				wide: width + 8 / 5
				foreach face faces [
					face/offset: as-pair x 0
					face/size: as-pair wide - 8 84
					draw-tile face
					x: x + wide
				]
				84
			]
		]
	]

	make-tile: function [name [word!] label [string!] return: [object!]][
		make face! [
			type: 'base
			offset: 0x0
			size: 0x0
			color: clear-color
			text: none
			extra: reduce [name label 'normal]
			flags: [all-over]
			options: [cursor: hand]
			actors: tile-actors
		]
	]

	draw-tile: function [face [object!] /local name label state fill border ink][
		set [name label state] face/extra
		if name = track [state: 'selected]
		set [fill border ink] select theme/looks/tile state
		size: kit/measure label theme/fonts/small-label
		middle: face/size/x / 2.0
		face/draw: compose/only [
			line-width 1 pen (border) fill-pen (fill)
			box (0.5, 0.5) (as-point2D face/size/x - 0.5 face/size/y - 0.5) 10
			translate (as-point2D middle - 20 10) (art/languages/:name)
			font (theme/fonts/small-label) pen (ink) text (as-point2D middle - (size/x / 2) 58) (label)
		]
	]

	tile-actors: object [
		on-over: func [face [object!] event [event! object!]][
			face/extra/3: pick [normal hover] event/away?
			draw-tile face
		]
		on-up: func [face [object!] event [event! object!]][
			if within? event/offset 0x0 face/size [
				choose-track unless track = face/extra/1 [face/extra/1]	;-- a second click cancels the choice
			]
		]
	]

	choose-track: func [name [word! none!]][
		track: name
		opened: any [find-chapter opened]
		fill-list
		show-list
		pages/show-address
	]

	;-- Steps

	get-faces: func [return: [block!]][
		reduce [index/scroller/face page/scroller/face to-list/face to-previous/face to-next/face dots]
	]

	show-list: func [][
		current: none
		pages/arrange
	]

	open-lesson: func [lesson [object!]][
		current: lesson
		opened: lesson/chapter
		shown-code: none
		show-step 1
	]

	show-step: function [number [integer!]][
		if number < 1 [exit]
		if number > length? current/steps [
			finish-lesson
			exit
		]
		set 'step number
		runner/stop
		document/set-items page make-items current/steps/:number
		code: find-code number
		if code <> shown-code [
			set 'shown-code code
			on-code code code
		]
		pages/arrange
	]

	finish-lesson: function ["Marks a lesson as finished, and shows the list with the next one, or the next chapter"][
		unless find done current/key [
			append done current/key
			write runner/home/:done-file mold/only done
		]
		following: select/same opened/lessons current
		unless following [
			chapter: select/same chapters opened
			unless all [chapter chapter/track = 'common][chapter: find-chapter]
			if chapter [set 'opened chapter]
		]
		fill-list
		show-list
		either following [document/show-face index following/row/face][show-chapter]
	]

	place: function ["Puts the list or the step in an area" offset [pair!] size [pair!]][
		listed?: none? current
		either listed? [
			document/place index offset size
		][
			document/place page offset + 0x38 size - as-pair 0 foot-height + 38
		]
		index/scroller/face/visible?: listed?
		kit/show-faces reduce [page/scroller/face to-list/face to-next/face dots] not listed?
		kit/show-faces reduce [to-previous/face] to logic! all [not listed? step > 1]
		unless listed? [
			to-list/face/offset: offset + -6x0
			last?: step = length? current/steps
			kit/set-label to-next either last? ["Finish"]["Next"]
			y: offset/y + size/y - (foot-height / 2)
			kit/place-buttons reduce [to-previous] as-pair offset/x y 10
			kit/place-buttons reduce [to-next] as-pair offset/x + size/x - 14 y -10
			draw-dots as-pair offset/x + (size/x / 2) - 100 y - 8
		]
	]

	draw-dots: function ["Shows the progress in the lesson" offset [pair!]][
		count: length? current/steps
		x: 100 - (count - 1 * 7)
		commands: copy [pen off]
		repeat number count [
			repend commands ['fill-pen pick [accent line-color] number = step 'circle as-pair x 8 4]
			x: x + 14
		]
		dots/draw: commands
		dots/offset: offset
	]
] theme/colors
