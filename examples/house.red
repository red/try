Red [Title: "Talk to the house" Needs: View]

; TURN is an ordinary function. The quotes in its arguments
; tell Red to pass the words as they are. So, in the console,
; you can type:  turn on the kitchen

rooms: [bedroom bathroom kitchen garage]

turn: function [
	"Switches the light of a room, or all the lights"
	'state [word!] "on or off"
	'the   [word!]
	'place [word!]
][
	if place = 'lights [
		foreach room rooms [
			do compose [turn (state) the (room)]
		]
		exit
	]
	either find rooms place [
		lamp: get place		; where it is in the drawing
		lamp/2: pick [255.222.120 62.60.84] state = 'on
	][
		print ["This house has no" place]
	]
	exit
]

view/tight [
	title "Home"
	base 420x300 draw [
		pen off
		fill-pen linear 24.24.66 120.76.120 0x0 0x300
		box 0x0 420x300
		fill-pen 250.245.215 circle 360x46 20
		fill-pen 60.110.80 box 0x268 420x300
		fill-pen 172.62.58 polygon 40x110 210x24 380x110
		fill-pen 232.214.190 box 62x110 358x280

		bedroom:  fill-pen 255.222.120 box 78x124 205x192 5
		bathroom: fill-pen 62.60.84 box 215x124 342x192 5
		kitchen:  fill-pen 62.60.84 box 78x202 205x270 5
		garage:   fill-pen 62.60.84 box 215x202 342x270 5

		pen 140.136.150
		text 86x128 "bedroom"  text 223x128 "bathroom"
		text 86x206 "kitchen"  text 223x206 "garage"
	]
]
