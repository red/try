Red [Title: "Turtle" Needs: View]

; The turtle knows a few words. REPEAT takes a block of the
; same words: its rule calls COMMANDS again.

models: [
	"Flower" {repeat 9 [
  color red
  repeat 4 [
    forward 95
    right 90
  ]
  color orange
  right 20
  repeat 4 [
    forward 70
    right 90
  ]
  right 20
]}
	"Star" {color blue
left 82
repeat 24 [
  forward 260
  right 165
]}
	"Rosette" {color teal
repeat 18 [
  repeat 36 [
    forward 9
    right 10
  ]
  right 20
]}
]

commands: [
	any [
		  'forward set n number! (go n)
		| 'left    set n number! (heading: heading - n)
		| 'right   set n number! (heading: heading + n)
		| 'repeat  set n integer! set b block! (again n b)
		| 'color   set c word!
			(append/only path reduce ['pen get c])
	]
]

go: func [distance [number!] /local from][
	from: place
	place: from + as-point2D
		distance * sine heading
		0 - (distance * cosine heading)
	append/only path reduce ['line from place]
]

again: func [count [integer!] what [block!]][
	loop count [parse what commands]
]

start: func [text [string!]][
	path: copy []	; all the lines
	place: (0, 0)
	heading: 0
	append clear drawing compose [
		translate (paper/size / 2) line-width 2 pen black
	]
	attempt [parse load/all text commands]
]

drawing: make block! 1000
path: []

view/flags [
	title "Turtle"
	below
	names: drop-list 170 select 1 data extract models 2 [
		code/text: copy pick models face/selected * 2
		start code/text
	]
	code: area 170x287 on-change [start face/text]
		react [face/size/y: face/parent/size/y - 53]
	return
	paper: base 310x320 white draw drawing rate 60 on-time [
		loop 3 [	; 3 lines each time
			unless empty? path [append drawing take path]
		]
	] react [	; the turtle starts in the middle
		room: face/parent/size - 200x20
		face/size: room
		drawing/2: room / 2
	]
	do [
		code/text: copy models/2
		start code/text
	]
] 'resize
