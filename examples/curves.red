Red [Title: "Curves" Needs: View]

; What you type becomes the body of a function: a program can
; load some code, then use it at once. Try  x * sin x * a

make-points: function [
	"Computes the curve of a formula"
	formula [string!]
	a		[number!]
	width	[integer!]
	return: [block!]
][
	f: func [x a] load/all formula
	collect [
		repeat i width [
			x: i - (width / 2)
			y: -30 * f x / 30.0 a
			keep as-point2D x max -2000 min 2000 y
		]
	]
]

view/flags [
	title "Curves"
	below
	formula: field 480 font-size 12 "3 * sin x * a"
	factor: slider 480 25%
	base 480x260 white react [
		room: face/parent/size - 20x86
		face/size: room
		formula/size/x: factor/size/x: room/x
		points: attempt [
			make-points formula/text 4 * factor/data room/x
		]
		if points [
			face/draw: compose [
				translate (room / 2)	; 0x0 is in the middle
				pen 205.210.220
				line -2000x0 2000x0 line 0x-2000 0x2000
				pen 200.30.50 line-width 3 line (points)
			]
		]
	]
] 'resize
