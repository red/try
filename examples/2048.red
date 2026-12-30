Red [Title: "2048" Needs: View]

; The board is a block of 16 numbers. The four moves are one
; function: each move only reads the cells in another order.

random/seed now/time/precise

moves: [
	left	[1 2 3 4  5 6 7 8  9 10 11 12  13 14 15 16]
	right	[4 3 2 1  8 7 6 5  12 11 10 9  16 15 14 13]
	up		[1 5 9 13  2 6 10 14  3 7 11 15  4 8 12 16]
	down	[13 9 5 1  14 10 6 2  15 11 7 3  16 12 8 4]
]

colors: [
	0	 62.66.88		2	 240.236.228
	4	 255.232.190	8	 255.212.130
	16	 255.184.100	32	 255.150.90
	64	 250.116.100	128	 245.120.150
	256	 235.140.200	512	 205.150.240
	1024 160.165.255	2048 120.210.250
]

digits: make font! [size: 18 style: 'bold]

; The drawing is made once, with 9 values for each cell.

drawing: compose [pen 45.48.64 font (digits)]
repeat row 4 [
	repeat column 4 [
		corner: as-pair column * 72 - 64 row * 72 - 64
		append drawing compose [
			fill-pen gray box (corner) (corner + 64x64) 8
			text (corner) ""
		]
	]
]

show-board: function [][
	repeat i 16 [
		number: board/:i
		label: either number = 0 [""][form number]
		margin: 64x64 - size-text/with canvas label
		cell: skip drawing i * 9 - 5
		cell/2: any [select colors number 120.230.190]
		cell/8: margin / 2 + cell/4
		cell/9: label
	]
	status/text: rejoin ["Score: " score]
]

add-tile: function ["Puts a 2 or a 4 in a free cell"][
	free: collect [
		repeat i 16 [if board/:i = 0 [keep i]]
	]
	board/(random/only free): pick [4 2] 1 = random 10
]

move-tiles: function [
	"Returns the board after a move"
	way [word!]
	/extern gain
][
	gain: 0
	after: copy board
	foreach [a b c d] select moves way [
		cells: reduce [a b c d]
		line: collect [
			foreach cell cells [
				if board/:cell > 0 [keep board/:cell]
			]
		]
		forall line [	; equal neighbors become one number
			if line/1 = line/2 [
				line/1: line/1 * 2
				gain: gain + line/1
				remove next line
			]
		]
		foreach cell cells [after/:cell: any [take line 0]]
	]
	after
]

play: func [way [word!] /local after][
	after: move-tiles way
	if after = board [exit]
	board: after
	score: score + gain
	add-tile
	show-board
	unless any [
		find board 0
		board <> move-tiles 'left
		board <> move-tiles 'up
	][
		status/text: rejoin ["Game over: " score]
	]
]

swipe: function ["Plays a drag" way [pair! point2D!]][
	wide: absolute way/x
	tall: absolute way/y
	case [
		20 > max wide tall [exit]
		wide > tall [play pick [left right] way/x < 0]
		true [play pick [up down] way/y < 0]
	]
]

start-game: func [][
	board: append/dup make block! 16 0 16
	score: 0
	loop 2 [add-tile]
	show-board
]

view [
	title "2048"
	status: text 190x26 bold font-size 14 "Score: 0"
	button 96x26 "New game" [
		start-game
		set-focus canvas
	]
	return
	canvas: base 296x296 45.48.64 font digits focus
		draw drawing
		on-key [
			if find moves event/key [play event/key]
		]
		on-down [from: event/offset]
		on-up [swipe event/offset - from]
	do [start-game]
]
