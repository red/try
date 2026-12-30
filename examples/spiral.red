Red [
	Title:	 "Spiral tides"
	Author:  "Cyphre"
	Needs:	 View
	License: "MIT"
	Notes:	 {Ported from Rebol to Red by Pekr, optimized by Nenad Rakocevic. Modified by DideC. Size adapted to Try Red.}
]

size: 420x360
ff: 0

make-spiral: func [wd angle buffer /local offset][
	ff: ff + 20
	offset: as-pair
		to integer! size/x / 2 + (10 * sine ff)
		to integer! size/y / 2 + (10 * cosine ff)

	repeat i 360 [
		append buffer as-pair
			offset/x + (i * sine angle + (wd * i))
			offset/y + (i * cosine angle + (wd * i))
	]
]

tv: angle: 0
color: random 255.255.255
op: :-
xx: random 20.20.20

view/tight/no-sync [
	title "Spiral"
	canvas: base size white rate 60 on-time [
		if color < 30.30.30 [op: :+  xx: random 20.20.20]
		if color > 200.200.200 [op: :-  xx: random 20.20.20]
		color: color op xx
		tv: tv - 0.2
		angle: angle - 1

		buffer: clear any [canvas/draw canvas/draw: make block! 400]
		compose/into [line-width 2 pen (color) line] buffer
		make-spiral tv angle buffer
		show canvas
	]
]
