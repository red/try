Red [Title: "Draw workshop" Needs: View]

; Pick a sample, change it: the picture follows. The text is
; tried on a tiny image first, so mistakes are ignored.

samples: [
	"Shapes" {pen off
fill-pen gold
circle 125x70 50
fill-pen leaf
box 25x140 115x220 12
fill-pen papaya
triangle
  135x220 180x140 225x220
pen navy
line-width 4
line 20x20 50x50 20x80}

	"Gradients" {pen off
fill-pen radial
  white gold orange
  95x75 100
circle 125x105 90

fill-pen linear
  255.0.100 90.0.255
  20x0 230x0
box 20x215 230x245 8}

	"Shadows" {pen off
fill-pen white
shadow 0x6 14 0 0.0.0.150
box 35x30 215x120 12

fill-pen 220.40.50
circle 125x185 40}

	"Rotations" {translate 125x130
pen off
fill-pen 220.40.50.170
ellipse 0x-20 115x40
rotate 60
ellipse 0x-20 115x40
rotate 60
ellipse 0x-20 115x40
rotate 60
ellipse 0x-20 115x40
rotate 60
ellipse 0x-20 115x40
rotate 60
ellipse 0x-20 115x40
fill-pen gold
circle 0x0 18}

	"Curves" {pen 170.20.40
line-width 5
fill-pen 255.90.110
shape [
  move 125x230
  curve
    0x140 40x10 125x90
  curve
    210x10 250x140 125x230
]}

	"Texts" {font big
pen 170.20.40
text 20x30 "Big"
pen 40.40.50
text 20x80 "dialects"

rotate -20 125x180 [
  pen off
  fill-pen gold
  box 40x160 210x205 8
  font small
  pen black
  text 60x170 "Small language"
]}
]

big: make font! [size: 30 style: 'bold]
small: make font! [size: 14]

show-drawing: function [text [string!]][
	commands: attempt [load/all text]
	if all [commands attempt [draw 1x1 commands]][
		canvas/draw: commands
	]
]

view/flags [
	title "Draw workshop"
	below
	names: drop-list 240 select 1 data extract samples 2 [
		code/text: copy pick samples face/selected * 2
		show-drawing code/text
	]
	code: area 240x262 font-name font-fixed font-size 9
		on-change [show-drawing face/text]
	return
	canvas: base 240x295 250.250.252
	react [	; both halves follow the size of the window
		room: canvas/parent/size - 30x20
		right: max 240 room/x / 2	; the pictures need 240 pixels
		left: room/x - right
		names/size: as-pair left 23
		code/size: as-pair left room/y - 33
		canvas/size: as-pair right room/y
		canvas/offset/x: left + 20
	]
	do [
		code/text: copy samples/2
		show-drawing code/text
	]
] 'resize
