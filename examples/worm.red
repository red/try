Red [
	Title:	"Worm"
	Author: ["Didier Cadieu" "Nenad Rakocevic"]
	Needs:	View
	Notes:	"Drag the red ball: all the others follow it."
]

system/reactivity/eat-events?: no						; make it as smooth as possible

win: layout [
	title "Drag the red ball"
	size 400x330
	across
	style ball: base 30x30 transparent draw [
		pen off fill-pen blue circle 15x15 14
	]
	ball ball ball ball ball ball ball ball return
	ball ball ball ball ball ball ball ball return
	ball ball ball ball ball ball ball ball return
	b: ball loose
	do [b/draw/4: red]
]

follow: func [left right /local old][
	all [point2D? old: left/extra left/offset: left/offset + old / 2]
	left/extra: right/offset
]

; One relation between each ball and the next one

faces: win/pane
while [not tail? next faces][
	react/link/later :follow [faces/1 faces/2]
	faces: next faces
]
view win
