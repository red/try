Red [Title: "Draw with words" Needs: View]

; A new dialect in a few rules: PARSE reads the words, and
; writes the drawing. Change the text in the window!

drawing: make block! 100
place: 10x10

shape: [
	(count: 1  size: 50  color: 'black)
	['a | 'an | set count integer!]
	any [
		  'big   (size: 85)
		| 'small (size: 25)
		| set word word! if (tuple? get/any word) (color: word)
	]
	set kind [
		  'circle | 'square | 'triangle | 'star
		| 'circles | 'squares | 'triangles | 'stars
	]
	(loop count [add-shape])
]

add-shape: function [][
	if place/x + size > (paper/size/x - 10) [
		set 'place as-pair 10 place/y + 95
	]
	half: size / 2
	middle: place + half
	repend drawing ['fill-pen get color]
	append drawing switch kind [
		circle   circles   [reduce ['circle middle half]]
		square   squares   [reduce ['box place place + size 4]]
		triangle triangles [make-star middle 3 half half / 2]
		star     stars     [make-star middle 5 half size / 5]
	]
	set 'place place + as-pair size + 10 0
]

make-star: function [center branches long short][
	collect [
		keep 'polygon
		repeat i branches * 2 [
			angle: i - 1 * 180 / branches
			far: either odd? i [long][short]
			keep center + as-point2D
				far * sine angle
				0 - (far * cosine angle)
		]
	]
]

read-words: func [text [string!] /local words][
	append clear drawing [pen off]
	place: 10x10
	words: load/all replace/all copy text "," " "
	parse words [any [shape | skip]]
]

view/flags [
	title "Draw with words"
	below
	story: area 480x70 {a big red circle and 3 small blue squares
a gold star, 2 green triangles, 9 small pink stars}
		react [face/size/x: face/parent/size/x - 20]
	paper: base 480x240 white draw drawing
		react [face/size: face/parent/size - 20x100]
	react [	; a new text, or a wider paper: it draws again
		paper/size
		attempt [read-words story/text]
	]
] 'resize
