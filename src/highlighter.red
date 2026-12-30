Red [
	Title:   "Colors for the source code of Red"
	File:	 %highlighter.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 {
		The code is described by a grammar for PARSE. Unlike LOAD, it accepts any text, even while the user is
		typing it. Only the comments, the strings, the other literal values and the set-words have a color.
	}
]

highlighter: context bind [
	runs:	  none										;-- receives [start end name-of-color ...], END is excluded
	brackets: none										;-- receives [position character ...]

	start: stop: none

	digit:	   charset "0123456789"
	letter:	   charset [#"a" - #"z" #"A" - #"Z"]
	blank:	   charset " ^-^/^M"
	delimiter: charset " ^-^/^M^"[](){};"
	glyph:	   complement delimiter

	string:	   [#"^"" any [#"^^" skip | not [#"^"" | newline] skip] opt #"^""]
	braces:	   [#"{" any [#"^^" skip | braces | not #"}" skip] opt #"}"]
	raw:	   [some #"%" #"{" thru [#"}" some #"%" | end]]
	binary:	   [opt ["2" | "16" | "64" | "85"] "#{" [thru #"}" | to end]]
	character: [{#"} [#"^^" thru #"^"" | skip #"^""]]
	file:	   [#"%" [string | some glyph]]
	tag:	   [#"<" [letter | #"/" | #"!"] some [string | not [#">" | newline] skip] #">"]
	number:	   [opt [#"+" | #"-"] [digit | #"." digit | opt [3 letter] #"$" digit]]
	address:   [some [not [#":" | #"/" | delimiter] skip] #":" glyph]
	email:	   [some [not [#"@" | delimiter | #"/" | #":"] skip] #"@" glyph]

	add: func [color [word!]][repend runs [index? start index? stop color]]

	code: [
		any [
			some blank
			| start: [
				  #";" [to newline | to end] stop: (add 'comment-ink)
				| [string | braces | raw | character] stop: (add 'string-ink)
				| [binary | tag | file | ahead [number | address | email | #"#"] some glyph] stop: (add 'value-ink)
				| [#"[" | #"]" | #"(" | #")"] (repend brackets [index? start first start])
				| #":" any glyph						;-- a get-word
				| some glyph stop: (if stop/-1 = #":" [add 'setter-ink])
				| skip
			]
		]
	]

	color-text: func [
		"Finds the colors and the brackets of a source code"
		text  [string!]									;-- from its current position
		list  [block!]									;-- receives [start end name-of-color ...]
		marks [block!]									;-- receives [position bracket ...]
	][
		runs: list
		brackets: marks
		parse/case text code
	]
] theme/colors
