Red [Title: "Charts" Needs: View]

; A chart is a title, a color, and labels with their values.
; Try other values, or add a day.

coffees: [
	title "Cups of coffee"
	color 214.110.40
	"Mon" 3  "Tue" 5  "Wed" 2  "Thu" 8  "Fri" 6
]

big: make font! [size: 15 style: 'bold]
small: make font! [size: 10]

make-chart: function [
	"Turns the description of a chart into a drawing"
	spec	[block!]
	size	[pair!]
	grown	[percent!] "Part of the final height"
	return: [block!]
	/local name value
][
	bars: copy []
	hue: gray
	head: ""
	parse spec [
		any [
			  'title set head string!
			| 'color set hue tuple!
			| set name string! set value number!
			  (repend bars [name value])
		]
	]
	top: 1
	foreach [name value] bars [top: max top value]
	wide: size/x - 40 / (length? bars) * 2
	bottom: size/y - 40
	x: 20
	drawing: compose [
		font big pen 50.50.60 text 20x12 (head)
		font small pen (hue) fill-pen (hue)
	]
	foreach [name value] bars [
		tall: to integer! bottom - 60 * value / top * grown
		middle: x + (wide * 35 / 100)
		append drawing compose [
			box (as-pair x bottom - tall)
				(as-pair x + (wide * 7 / 10) bottom) 4
			pen 90.90.100
			text (as-pair middle - (4 * length? name) bottom + 6)
				(name)
			text (as-pair middle - 4 bottom - tall - 22)
				(form value)
			pen (hue)
		]
		x: x + wide
	]
	drawing
]

grown: 0%

view/tight/flags [
	title "Chart"
	base 480x300 white rate 60 on-time [
		grown: min 100% grown + 4%
		face/draw: make-chart coffees face/size grown
		if grown = 100% [face/rate: none]
	] react [
		face/size: face/parent/size
		face/draw: make-chart coffees face/parent/size grown
	]
] 'resize
