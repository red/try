Red [
	Title:   "Page with the changes of each version"
	File:	 %changelog.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 "The versions are on a line of time, in a column at the middle of the page."
]

changelog: context bind [
	page:		  none									;-- document with the versions, the latest one first
	column-width: 700
	indent:		  46									;-- place of the changes in the column

	start: function [
		parent	 [object!]
		versions [block!]								;-- [number date [text ...] ...]
		/local number date texts
	][
		set 'page document/make-document parent
		items: reduce [make-title "Changelog" theme/fonts/page-title 34]
		parse versions [
			any [
				set number tuple! set date date! set texts block! mark: (
					append items make-version number date texts (length? items) = 1 tail? mark
				)
			]
		]
		document/set-items page items
	]

	show-page: func [visible? [logic!]][
		kit/show-faces reduce [page/scroller/face] visible?
	]

	place: func ["Puts the page in an area" offset [pair!] size [pair!]][
		document/place page offset size
	]

	find-left: func ["Returns the left side of the column" width [integer!] return: [integer!]][
		max 20 to integer! width - column-width / 2
	]

	make-title: func [
		text	[string!]
		letters [object!]
		space	[integer!]								;-- above the text
		return: [object!]
	][
		make document/item! [
			faces: reduce [prose/make-text text 100 letters]
			top: space
			gap: 0
			fit: function [width [integer!] return: [integer!]][
				left: find-left width
				prose/set-width faces/1 width - (2 * left)
				faces/1/offset: as-pair left top
				top + faces/1/size/y
			]
		]
	]

	make-version: function [
		number	[tuple!]
		date	[date!]
		texts	[block!]
		first?	[logic!]								;-- the latest version
		last?	[logic!]								;-- the line of time ends there
		return: [object!]
	][
		month: pick system/locale/months date/month
		make document/item! [
			faces: collect [
				keep make face! [type: 'base color: clear-color enabled?: no]
				foreach text texts [keep prose/make-text text 100 theme/fonts/body]
			]
			gap: 26
			title: form number
			day: rejoin [date/day " " month " " date/year]
			inside: pick [accent page-color] first?
			end?: last?
			fit: function [width [integer!] return: [integer!]][
				left: find-left width
				wide: width - (2 * left)
				y: 34
				dots: copy []
				foreach text next faces [
					prose/set-width text wide - indent
					text/offset: as-pair left + indent y
					repend dots ['circle as-pair indent - 14 y + 12 2.5]
					y: y + text/size/y + 4
				]
				size: kit/measure title theme/fonts/title
				faces/1/offset: as-pair left 0
				faces/1/size: as-pair wide y + 34
				faces/1/draw: compose [
					line-width 2 pen (either end? ['off]['line-color]) line 8x20 (as-pair 8 y + 34)
					pen accent fill-pen (inside) circle 8x14 5
					font (theme/fonts/title) pen ink text 30x3 (title)
					font (theme/fonts/small) pen soft-ink text (as-point2D 42 + size/x 7) (day)
					pen off fill-pen soft-ink (dots)
				]
				y
			]
		]
	]
] theme/colors
