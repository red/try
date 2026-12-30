Red [Title: "Snake" Needs: View]

; The snake is a block of places. To move: add a head, remove
; the tail. To grow: do not remove the tail.

grid: 21x14		; number of squares
turns: [up 0x-1 down 0x1 left -1x0 right 1x0]

prepare: func [][
	snake: copy [6x7 5x7 4x7]
	way: next-way: 1x0
	put-apple
	draw-all
]

put-apple: func [][
	until [
		apple: random grid
		not find snake apple
	]
]

move-snake: func [/local head][
	way: next-way
	head: snake/1 + way
	if any [find snake head not within? head 1x1 grid][
		canvas/rate: none
		print ["Length:" length? snake]
		prepare
		exit
	]
	insert snake head
	either head = apple [put-apple][take/last snake]
	draw-all
]

draw-all: func [/local place][
	drawing: compose [
		pen off
		fill-pen 230.60.60 circle (apple * 20 - 10x10) 8
		fill-pen 90.190.110
	]
	foreach place snake [
		repend drawing [
			'box place - 1x1 * 20 + 1x1 place * 20 - 1x1 5
		]
	]
	canvas/draw: drawing
]

view/tight [
	title "Snake: use the arrow keys"
	canvas: base 420x280 34.38.48 focus
		on-time [move-snake]
		on-key [
			if turn: select turns event/key [
				if turn + way <> 0x0 [next-way: turn]
			]
			unless canvas/rate [canvas/rate: 8]
		]
	do [prepare]
]
