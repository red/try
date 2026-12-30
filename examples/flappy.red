Red [Title: "Flappy Red" Needs: View]

; The game is one drawing, made once. The bird and the pipes
; are drawn around 0x0. TRANSLATE puts them at their places:
; each step of the game only changes a few numbers in there.

random/seed now/time/precise

pipe: [
	fill-pen 70.150.75
	box 5x-400 55x-60
	box 5x60 55x400
	fill-pen 110.195.95
	box 0x-72 60x-52 4
	box 0x52 60x72 4
]

digits: make font! [size: 26 style: 'bold]
score:  0

scene: compose/only [
	pen off
	fill-pen linear 110.190.235 225.245.250 0x0 0x290
	box 0x0 360x290
	fill-pen 255.255.255.110
	ellipse 20x60 100x26 ellipse 50x44 50x36
	ellipse 110x110 90x22 ellipse 140x98 40x28
	pipes:
	translate 240x165 (pipe)
	translate 450x120 (pipe)
	translate 660x190 (pipe)
	fill-pen 120.180.80 box 0x290 360x298
	fill-pen 225.195.135 box 0x298 360x320
	bird: translate 90x160 [
		tilt: rotate 0 0x0 [
			fill-pen 220.45.50 ellipse -17x-13 34x26
			fill-pen 250.140.125 ellipse -8x1 19x10
			wing: fill-pen 160.25.40 ellipse -22x-8 20x11
			fill-pen white circle 8x-5 6
			fill-pen black circle 10x-5 3
			fill-pen 250.185.60 triangle 14x-1 27x3 13x7
		]
	]
	font digits pen white
	points: text 170x8 "0"
]

start-game: func [][
	alive?: yes
	height: 140
	fall: score: 0
	pipes/2: 375x150
	pipes/5: 585x110
	pipes/8: 795x190
	points/3: "0"
	canvas/rate: 60
]

flap: func [][
	unless canvas/rate [start-game]
	if alive? [fall: -5.6]
]

move-pipes: func [/local place][
	foreach index [2 5 8][
		place: pipes/:index - 3x0
		if place/x = 30 [
			score: score + 1
			points/3: form score
		]
		if place/x = -60 [	; it comes back at the right
			place: as-pair 570 70 + random 150
		]
		pipes/:index: place
		if all [
			place/x > 18
			place/x < 102
			40 < absolute height - place/y
		][alive?: no]
	]
]

move-all: func [][
	if alive? [move-pipes]
	fall: fall + 0.35					; gravity
	height: max 12 height + fall
	bird/2: as-point2D 90 height
	tilt/2: fall * 5
	wing/4: pick [-22x-2 -22x-10] fall < 0
	if height > 278 [					; the ground
		canvas/rate: none
		print ["Score:" score]
	]
]

view/tight [
	title "Flappy Red: click, or press a key"
	canvas: base 360x320 focus draw scene
		on-down [flap]
		on-key [flap]
		on-time [move-all]
]
