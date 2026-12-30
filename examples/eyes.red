Red [Title: "Look at me" Needs: View]

; Draw describes the picture. LEFT-EYE and RIGHT-EYE mark two
; places in it: moving the mouse changes the circles there.

look: function [
	"Turns an eye to the mouse"
	center [pair!]
	mouse  [pair! point2D!]
][
	way: mouse - center
	far: max 1 distance? mouse center
	center + (way / far * min far 24)
]

view/tight [
	title "Look at me"
	base 360x260 255.205.70 all-over draw [
		pen off fill-pen white
		circle 115x110 55
		circle 245x110 55
		fill-pen 40.30.20
		left-eye: circle 115x110 24
		right-eye: circle 245x110 24
		fill-pen off pen 170.80.20 line-width 9 line-cap round
		arc 180x160 80x50 25 130
	]
	on-over [
		left-eye/2: look 115x110 event/offset
		right-eye/2: look 245x110 event/offset
	]
]
