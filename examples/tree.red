Red [Title: "A tree" Needs: View]

; GROW writes a branch in the drawing, then calls itself for
; the two smaller branches at its end.

grow: function [
	place [point2D!]
	angle [number!]
	size  [number!]
][
	top: place + as-point2D
		size * sine angle
		0 - (size * cosine angle)
	repend drawing [
		'pen pick [110.150.60 120.80.50] size < 14
		'line-width size / 9
		'line place top
	]
	if size > 7 [
		grow top angle - (left/data * 90) size * 0.77
		grow top angle + (right/data * 90) size * 0.74
	]
]

view [
	title "Tree"
	below
	base 420x290 250.247.235 react [
		left/data right/data	; the sliders start it again
		drawing: make block! 5000
		append drawing [line-cap round]
		grow (210, 285) 0 66
		face/draw: drawing
	]
	across
	left: slider 200 30%
	right: slider 200 22%
]
