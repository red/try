Red [
	Title:	"Color mixer"
	Author: "Nenad Rakocevic"
	Needs:	View
]

; REACT makes the link: when a slider moves, Red evaluates again
; the reactions that use its data. Nothing else to write.

to-level: func [part [percent!]][to integer! 255 * part]

view [
	title "Color mixer"
	below
	r: slider 280 80%
	g: slider 280 30%
	b: slider 280 40%
	box: base 280x120 react [
		face/color: as-color to-level r/data to-level g/data to-level b/data
	]
	text 280 center font-size 14 react [
		face/text: form box/color
	]
]
