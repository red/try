Red [
	Title:   "Texts with a few marks"
	File:	 %prose.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 "The marks are: *strong*, _slanted_, `code` and [label](address)."
]

prose: context bind [
	convert: function [
		"Removes the marks of a text"
		source	[string!]
		return: [block!]								;-- text, styles and links: [position length address ...]
		/local part address
	][
		text: make string! length? source
		styles: make block! 20
		links: make block! 6
		add: func [part [string!] style [block!]][
			repend styles [as-pair 1 + length? text length? part]
			append styles style
			append text part
		]
		source: copy source
		parse source [any [change [newline some [tab | " "] "- "] "•" | skip]]
		parse trim/lines source [
			any [
				  "•" (append text "^/• ")
				| "*" copy part to "*" skip (add part [bold])
				| "_" copy part to "_" skip (add part [italic])
				| "`" copy part to "`" skip (add part compose [(theme/fonts/code/name) 10 (code-ink) backdrop (code-ground)])
				| "[" copy part to "](" 2 skip copy address to ")" skip (
					repend links [1 + length? text length? part address]
					add part compose [(link-ink) underline]
				)
				| copy part skip (append text part)
			]
		]
		reduce [text styles links]
	]

	make-text: function [
		"Returns a face that shows a text"
		source	[string!]
		width	[integer!]
		font	[object!]
		return: [object!]
		/local text styles links
	][
		set [text styles links] convert source
		face: make-face 'rich-text						;-- can be measured before it is shown
		face/color: glass-color
		face/font: font
		if font/size <= 12 [face/line-spacing: 2 * font/size]	;-- one and a half times the letters
		face/text: text
		face/data: styles
		face/extra: links
		face/flags: [all-over]
		face/options: make block! [cursor: arrow]
		face/actors: text-actors
		set-width face width
		face
	]

	color-styles: function ["Gives the colors of the current look to the marked parts of a text" face [object!]][
		styles: face/data
		modify styles 'owned none						;-- a single refresh, at the end
		parse styles [
			any [
				  ahead [tuple! 'backdrop] change skip (code-ink) skip change skip (code-ground)
				| ahead [tuple! 'underline] change skip (link-ink)
				| skip
			]
		]
		face/data: styles
	]

	set-width: func ["Wraps the text again" face [object!] width [integer!]][
		face/size/x: width
		face/size/y: 2 + to integer! second size-text face
	]

	find-link: function [face [object!] point [pair! point2D!] return: [string! none!]][
		position: offset-to-char face point
		foreach [start length address] face/extra [
			if all [position >= start position < (start + length)][return address]
		]
		none
	]

	text-actors: object [
		on-over: func [face [object!] event [event! object!] /local shape][
			unless empty? face/extra [
				shape: pick [hand arrow] to logic! all [not event/away? find-link face event/offset]
				if shape <> face/options/cursor [face/options/cursor: shape]
			]
		]
		on-up: func [face [object!] event [event! object!] /local address][
			unless empty? face/extra [
				if address: find-link face event/offset [
					either #"?" = first address [
						pages/open-address split next address "&"
					][
						browse to url! address
					]
				]
			]
		]
	]
] theme/colors
