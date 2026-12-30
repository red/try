Red [
	Title:	"Simple GUI livecoding demo"
	Author: "Nenad Rakocevic"
	Needs:	View
	Notes:	"Size adapted to Try Red, first text and resizing added."
]

; Type VID code at the right: the widgets are shown at the left,
; and they work, with their events and their reactions.

view/flags [
	title "Red Livecoding"
	output-panel: panel 235x300
	source-area: area 235x300 wrap font-name font-fixed font-size 9 {below
text "Move the slider:"
s: slider 130 40%
progress 130 react [
  face/data: s/data
]
button "Hello" [
  print "Hello!"
]} on-key-up [
		attempt [output-panel/pane: layout/only load source-area/text]
	]
	react [	; both halves follow the size of the window
		half: to pair! source-area/parent/size - 30x20 / 2x1
		output-panel/size: source-area/size: half
		source-area/offset/x: half/x + 20
	]
	do [output-panel/pane: layout/only load source-area/text]
] 'resize
