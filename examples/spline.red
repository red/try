Red [
	Title:	 "Spline"
	Author:  "Xie Qingtian, Nenad Rakocevic"
	Needs:	 View
	License: "MIT"
	Notes:	 "Size adapted to Try Red."
]

; Drag the points: the curve is a reaction that uses their
; positions, so it is drawn again each time one of them moves.

view/tight/flags [
	title "Spline"
	style nub: base glass 14x14 loose draw [
		pen pink fill-pen 255.20.147.100 circle 7x7 6
	]
	canvas: base white 360x320 react [
		face/size: face/parent/size
	] react [
		face/draw: reduce [
			'line-width 3 'pen 40.60.120 'spline
			p1/offset + 7 p2/offset + 7 p3/offset + 7
			p4/offset + 7 p5/offset + 7 p6/offset + 7
		]
	]
	at 30x240  p1: nub
	at 75x70   p2: nub
	at 145x180 p3: nub
	at 200x250 p4: nub
	at 250x60  p5: nub
	at 300x190 p6: nub
] 'resize
