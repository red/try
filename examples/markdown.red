Red [Title: "Markdown viewer" Needs: View]

; PARSE turns the Markdown text into rich text. All the rules
; of the format are in the block below.

sample: {# Red and Markdown

This text is *live*: change it, and the page
follows. It knows **bold**, *italic* and `code`.

## A list
- parse the text
- write the *rich text*
- that is all!}

plain: complement charset "*`^/"

inline: [
	  "**" copy text to "**" 2 skip
		(repend page [<b> text </b>])
	| "*" copy text to "*" skip
		(repend page [<i> text </i>])
	| "`" copy text to "`" skip (
		append page compose/deep [
			font [(font-fixed) 11] [brick [(text)]]
		]
	)
	| copy text [some plain | skip] (append page text)
]
line: [any [not newline inline] [newline | end]]
heading: [line (append page [</b> </font> "^/"])]

markdown: [
	any [
		"## " (append page [font 15 <b>]) heading
		| "# " (append page [font 22 <b>]) heading
		| "- " (append page "   • ") line (append page "^/")
		| newline (append page "^/")
		| not end line (append page " ")
	]
]

convert: func [source [string!]][
	page: make block! 100
	parse source markdown
	rtd-layout/with page result
]

view/flags [
	title "Markdown"
	source: area 230x290 sample wrap on-change [
		attempt [convert face/text]
	]
	result: rich-text 230x290 white
	react [	; both halves follow the size of the window
		half: to pair! result/parent/size - 30x20 / 2x1
		source/size: result/size: half
		result/offset/x: half/x + 20
	]
	do [convert sample]
] 'resize
