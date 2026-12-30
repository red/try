Red [
	Title:	"Bubbles"
	Author: [REBOL version "Gabriele Santilli" Red port "Gregg Irwin"]
	Needs:	View
	Notes:	"Size adapted to Try Red."
]

bubbles: make block! 1500
d: [
	pen 80.80.255.175
	fill-pen linear 0x0 0 360 90 1 1 10.10.255 0.0.100
	box 0x0 360x360
]

random/seed now/time/precise

rand: func [v][random v]
rnd-pair: does [as-pair rand 360 rand 360]

move-bubble: func [bubble][
	bubble/1/x: bubble/1/x - 3 + rand 5
	bubble/1/y: bubble/1/y - 2 - rand 6
	if bubble/1/y < -24 [bubble/1/y: 384]
	bubble/-10: bubble/1 - (bubble/2 / 3)
]

loop 80 [
	insert insert bbl: insert tail d [
		fill-pen radial 150x150 30 450 0 1 1
			128.128.255.105 90.90.255.165 80.80.255.175
		circle
	] rnd-pair 4 + rand 20

	; Take these adjustments out for flat, cartoonish bubbles
	bbl/-8: bbl/2 * 2									; gradient end
	bbl/-9: to integer! bbl/2 * 0.2						; gradient start
	bbl/-10: (bbl/1 - (bbl/2 / 3))						; gradient offset

	append/only bubbles bbl
]

view/no-sync [
	title "Bubbles"
	size 360x360
	origin 0x0
	canvas: base 360x360 10.10.255 draw d rate 60
	on-time [
		foreach bubble bubbles [move-bubble bubble]
		show canvas
	]
]
