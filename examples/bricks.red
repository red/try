Red [Title: "Bricks" Needs: View]

; The whole game is one drawing. BRICKS, BALL and BAT mark the
; places that change in it.

size: 420x300
colors: [220.60.60 240.140.50 245.200.70 90.180.110 70.140.220]

prepare: func [][
	place: 210x240
	speed: 3x-4
	drawing: compose [
		pen off
		bat: fill-pen white box 180x280 240x288 4
		ball: fill-pen 250.240.160 circle (place) 6
		bricks:
	]
	repeat row 5 [
		repeat column 8 [
			corner: as-pair column * 51 - 45 row * 18 + 12
			repend drawing [
				'fill-pen colors/:row
				'box corner corner + 47x14 3
			]
		]
	]
	canvas/draw: drawing
]

move-ball: func [][
	place: place + speed
	if within? place bat/4 - 8x6 76x12 [
		speed/y: negate absolute speed/y
		; the sides of the bat change the direction:
		side: to integer! place/x - bat/4/x - 30 / 7
		if side <> 0 [speed/x: side]
	]
	if place/x < 6 [speed/x: absolute speed/x]
	if place/x > 414 [speed/x: negate absolute speed/x]
	if place/y < 6 [speed/y: absolute speed/y]
	hit: bricks
	while [not tail? hit][
		if within? place hit/4 - 5x5 57x24 [
			remove/part hit 6
			speed/y: negate speed/y
			break
		]
		hit: skip hit 6
	]
	ball/4: place
	case [
		place/y > 300 [end-game "Try again!"]
		tail? bricks  [end-game "You win!"]
	]
]

end-game: func [message [string!]][
	canvas/rate: none
	print message
]

view/tight [
	title "Bricks: click to play"
	canvas: base size 30.32.44 all-over
		on-over [
			left: to integer! event/offset/x - 30
			bat/4/x: max 0 min 360 left
			bat/5/x: bat/4/x + 60
		]
		on-down [
			unless canvas/rate [
				prepare
				canvas/rate: 60
			]
		]
		on-time [move-ball]
	do [prepare]
]
