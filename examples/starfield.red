Red [
	Title:	"Starfield"
	Author: "Nenad Rakocevic"
	Needs:	View
	Notes:	{
		A port of the coding challenge made for Processing. Move the mouse from left to right to go faster. Size and
		number of stars adapted to Try Red.
	}
]

num:	400												; number of stars
speed:	6												; initial speed
size:	460x340
stars:	make block! num

pts:	as-point2D 0 size/x
hsx:	as-point2D 0 size/x / 2
hsy:	as-point2D 0 size/y / 2

in-range: function [low [number!] high [number!]][
	r: high - low
	(random r) - (r / 2)
]

rescale: func [value [float!] low [point2D!] high [point2D!]][
	(value - low/x) / (low/y - low/x) * (high/y - high/x) + high/x
]

get-new-location: func [/init][
	as-point3D
		in-range negate size/x / 2 size/x / 2
		in-range negate size/y / 2 size/y / 2
		either init [random size/x / 2][size/x / 2]
]

make-stars: func [/local list][
	list: make block! num * 9
	loop num [
		append stars object [
			pos: get-new-location/init
			pz: pos/z
			circle: tail list							; its place in the drawing
		]
		append list [circle (0, 0) 0 pen white line (0, 0) (0, 0) pen off]
	]
	list
]

move-stars: function [face event][
	foreach star stars [
		star/pos/z: star/pos/z - speed
		if star/pos/z < 1 [								; the star leaves the screen
			star/pos: get-new-location
			star/pz: star/pos/z
		]
		s: star/pos
		canvas: star/circle
		canvas/2: as-point2D
			rescale s/x / s/z (0, 1) hsx
			rescale s/y / s/z (0, 1) hsy
		canvas/3: rescale s/z hsx (3, 0)				; radius
		canvas/7: as-point2D							; start of the line
			rescale s/x / star/pz (0, 1) hsx
			rescale s/y / star/pz (0, 1) hsy
		canvas/8: canvas/2
		star/pz: s/z
	]
	show face
]

view/tight/no-sync compose/deep/only [
	title "Starfield"
	base (size) black rate 60 all-over
		draw [pen off fill-pen white translate (size / 2) (make-stars)]
		on-over [speed: rescale to float! event/offset/x pts (0, 30)]
		on-time :move-stars
]
