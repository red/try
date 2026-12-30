Red [Title: "Text workshop" Needs: View]

; Rich text is a dialect: a word gives a style to the block
; that follows it, and blocks can be nested. The window shows
; the code of a sample, and reads it again when you change it.

samples: [
	"A menu" [
		font 26 [b/crimson ["Chez Red^/"]]
		i/gray ["Open all day long^/^/"]

		b ["Soup of words"] "   $4.50^/"
		font 9 [gray ["With commas^/^/"]]

		b ["Block cake"] "   $6.00^/"
		font 9 [gray ["In brackets^/^/"]]

		bg gold [b [" Free refinements "]]
	]
	"All the styles" [
		b ["Bold"] ", " i ["italic"] ", "
		u ["underlined"] ", " s ["deleted"]
		"^/^/"
		font 22 ["Large"] " and "
		font 8 ["small"]
		"^/^/"
		font "Georgia" ["Another font"]
		"^/^/"
		bg papaya [" A background "]
		"^/^/"
		b/i/u/leaf ["All of them at once"]
	]
	"A rainbow" [
		b [
			font 20 [red ["R"]]
			font 24 [orange ["A"]]
			font 28 [gold ["I"]]
			font 32 [leaf ["N"]]
			font 28 [aqua ["B"]]
			font 24 [blue ["O"]]
			font 20 [purple ["W"]]
		]
		"^/^/"
		i ["Seven letters, seven colors"]
	]
	"A story" [
		font 34 [b/crimson ["O"]]
		font 14 ["nce upon a time^/^/"]
		"A " b/red ["red"] " word met a "
		b/blue ["blue"] " one. They did "
		"not have the same type, but "
		"they lived in the same block.^/^/"
		font 9 [gray ["To be continued"]]
	]
	"A program" [
		font "Courier New" [
			gray ["; A greeting^/"]
			blue ["name:"]
			leaf [{ "Nina"^/}]
			b ["print"] " ["
			leaf [{"Hello"}] " name]^/^/"
			bg 40.44.52 [
				gold [" Hello "]
				white ["Nina "]
			]
		]
	]
]

view/flags [
	title "Text workshop"
	below
	names: drop-list 240 select 1 data extract samples 2 [
		code/text: mold/only samples/(face/selected * 2)
	]
	code: area 240x267 font-name font-fixed font-size 9
	return
	sheet: panel 240x300 255.253.246 [
		origin 14x12
		page: rich-text 214x276 255.253.246 font-size 11 react [
			attempt [rtd-layout/with load/all code/text page]
		]
	]
	react [	; both halves follow the size of the window
		half: to pair! sheet/parent/size - 30x20 / 2x1
		names/size/x: half/x
		code/size: half - 0x33
		sheet/size: half
		sheet/offset/x: half/x + 20
		page/size: half - 26x24
	]
	do [code/text: mold/only samples/2]
] 'resize
