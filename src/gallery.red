Red [
	Title:   "List of the examples"
	File:	 %gallery.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 "The examples are described in %examples/catalog.red, with a dialect of a few words."
]

gallery: context bind [
	script!: object [
		file:	 none
		source:	 none									;-- text of the script
		edited:	 none									;-- the same with the changes of the user, if any
		group:	 none
		title:	 none
		about:	 none									;-- a few words for the list
		notes:	 none									;-- what is worth a look in the code
		tries:	 none									;-- lines for the console, while the script runs
		picture: none									;-- Draw block of 52x40 pixels
		row:	 none									;-- its row in the list
	]

	scripts:  make block! 60
	current:  none
	list:	  none
	info:	  none									;-- faces above the editor: title and notes
	on-pick:  none									;-- function called when the user chooses a script
	sheet:	  none									;-- image with the pictures of the scripts
	names:	  none									;-- names of the scripts, in the order of their pictures
	changes-file: %try-red-changes.txt

	;-- Catalog

	load-catalog: function [
		"Fills the list of scripts from their description"
		spec	[block!]
		/local group file source title about notes drawing line data data-names
	][
		parse spec [
			some [
				  'pictures set data binary! set data-names block! (
					set 'sheet load/as data 'webp
					set 'names data-names
				  )
				| 'group set group string!
				| 'script set file file! set source binary!
				  (title: about: notes: drawing: none  tries: make block! 4)
				  any [
					  'title set title string!
					| 'about set about string!
					| 'notes set notes string!
					| 'icon set drawing block!
					| 'try set line string! (append tries line)
				  ]
				  (
					append scripts make script! reduce [
						to set-word! 'file file
						to set-word! 'source to string! source
						to set-word! 'group group
						to set-word! 'title title
						to set-word! 'about about
						to set-word! 'notes notes
						to set-word! 'tries tries
						to set-word! 'picture draw-picture file drawing
					]
				  )
			]
		]
	]

	draw-picture: function [
		"Returns the picture of a script, with round corners"
		file	[file!]
		drawing [block! none!]							;-- for a script without a picture in the sheet
		return: [block!]
	][
		index: find names load first split form file "."
		content: case [
			drawing [drawing]
			index	[
				index: -1 + index? index
				row: to integer! index / 8
				compose [image (sheet) 0x0 52x40 crop (as-pair index % 8 * 104 row * 80) 104x80]
			]
			true	[[pen off fill-pen line-color box 0x0 52x40]]
		]
		compose/deep/only [
			clip [
				move 6x0 line 46x0 arc 52x6 6 6 0 sweep line 52x34 arc 46x40 6 6 0 sweep
				line 6x40 arc 0x34 6 6 0 sweep line 0x6 arc 6x0 6 6 0 sweep
			] (content)
			fill-pen shade-color line-width 1 pen edge-color box (0.5, 0.5) (51.5, 39.5) 6
		]
	]

	find-script: function ["Returns the script that has this name" file [file!] return: [object! none!]][
		foreach script scripts [if script/file = file [return script]]
		none
	]

	;-- Changes of the user

	load-changes: function [][
		foreach [file text] kit/load-kept changes-file [
			if script: find-script file [script/edited: text]
		]
	]

	keep-code: function ["Keeps the text of a script, if the user has changed it" file [file!] text [string!]][
		unless script: find-script file [exit]
		edited: either strict-equal? text script/source [none][copy text]
		if strict-equal? edited script/edited [exit]
		script/edited: edited
		changes: make block! 20
		foreach script scripts [
			if script/edited [repend changes [script/file script/edited]]
		]
		write runner/home/:changes-file mold/only changes
	]

	;-- List

	start: function [parent [object!]][
		set 'list document/make-document parent
		items: make block! 80
		group: none
		foreach script scripts [
			if group <> script/group [
				group: script/group
				append items document/make-text rejoin ["*" group "*"] theme/fonts/small 18
			]
			script/row: document/make-row compose/only [
				title: (script/title)
				about: (script/about)
				picture: (script/picture)
			]
			script/row/action: does compose [pick-script (script)]
			append items document/make-row-item script/row 4
		]
		document/set-items list items
		set 'info reduce [
			prose/make-text "" 400 theme/fonts/heading
			prose/make-text "" 400 theme/fonts/body
		]
		foreach text info [
			text/color: page-color
			append text/options [ground: page-color]
		]
		append parent/pane info
	]

	pick-script: func ["Makes a script the current one" script [object!]][
		select-script script
		on-pick script
	]

	select-script: function [script [object! none!]][
		before: current
		set 'current script
		foreach changed reduce [before script][
			if changed [
				changed/row/selected?: same? changed script
				document/paint-row changed/row 'normal
			]
		]
		if script [document/show-face list script/row/face]
	]

	place: func ["Puts the list in an area" offset [pair!] size [pair!]][document/place list offset size]

	place-info: function [
		"Puts the notes on the current script at a place, and returns their height"
		offset	[pair!]
		width	[integer!]
		return: [integer!]
		/local title notes text styles links
	][
		unless current [return 0]
		set [title notes] info
		title/text: current/title
		prose/set-width title width
		title/offset: offset
		set [text styles links] prose/convert any [current/notes ""]
		notes/data: styles
		notes/text: text
		prose/set-width notes width
		notes/offset: offset + as-pair 0 title/size/y + 4
		notes/offset/y + notes/size/y - offset/y
	]
] theme/colors
