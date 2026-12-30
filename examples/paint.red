Red [Title: "Paint" Needs: View]

; A drawing is a list. Pressing the button adds a line at its
; end, moving the mouse adds points to this line.

ink: 40.40.50

view/flags [
	title "Paint"
	backdrop white
	space 4x10
	style color: base 26x26 [ink: face/color]
	color 40.40.50  color 220.40.50  color 250.150.30
	color 250.210.60  color 70.170.90
	color 40.120.220  color 150.80.200
	button 42x26 "Undo" [
		clear any [find/last canvas/draw 'pen []]
	]
	button 42x26 "Clear" [clear skip canvas/draw 4]
	thick: slider 172x26 20%
		react [face/size/x: max 0 face/parent/size/x - 322]
	return
	canvas: base 474x270 246.246.242 all-over
		draw [line-join round line-cap round]
		on-down [
			append canvas/draw compose [
				pen (ink)
				line-width (2 + to integer! 30 * thick/data)
				line (event/offset) (event/offset + 0x1)
			]
		]
		on-over [
			if event/down? [append canvas/draw event/offset]
		]
		react [face/size: face/parent/size - 20x56]
] 'resize
