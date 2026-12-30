Red [
	Title: "The tour, chapter: Projects"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter projects "Projects" "Whole programs, step by step"

	lesson "Build an app" "A paint program, step by step" [
		step "Follow the mouse"
			{Pressing the button adds a line to the drawing. Moving the mouse adds points to this line, which is the
				last one. And the paper follows the size of the window.}
			code {Red [Title: "Paint" Needs: View]

view/flags [
	title "Paint"
	canvas: base 440x280 white all-over draw []
		on-down [
			append canvas/draw compose [
				line (event/offset) (event/offset)
			]
		]
		on-over [
			if event/down? [
				append canvas/draw event/offset
			]
		]
		react [face/size: face/parent/size - 20]
] 'resize
}
			{Paint something, then look at the drawing. It is your picture:}
			try {probe canvas/draw}

		step "Choose a color"
			{`style` makes the color buttons, and `space` puts them close to each other. Each new line starts with the
				current color, `ink`.}
			code {Red [Title: "Paint" Needs: View]

ink: black

view/flags [
	title "Paint"
	space 4x10
	style color: base 26x26 [ink: face/color]
	color black  color red  color orange
	color leaf  color blue  color purple
	return
	canvas: base 440x260 white all-over
		draw [
			line-width 5 line-join round line-cap round
		]
		on-down [
			append canvas/draw compose [
				pen (ink)
				line (event/offset) (event/offset)
			]
		]
		on-over [
			if event/down? [
				append canvas/draw event/offset
			]
		]
		react [face/size: face/parent/size - 20x56]
] 'resize
}
			try {ink: 0.200.180}
			task {Add `color white`: you have an eraser.}

		step "Undo"
			{Each line starts with the word `pen`. To cancel the last one, remove everything from there. `Clear`
				keeps only the six first values.}
			code {Red [Title: "Paint" Needs: View]

ink: black

view/flags [
	title "Paint"
	space 4x10
	style color: base 26x26 [ink: face/color]
	color black  color red  color orange
	color leaf  color blue  color purple
	button "Undo"  [clear find/last canvas/draw 'pen]
	button "Clear" [clear skip canvas/draw 6]
	return
	canvas: base 440x260 white all-over
		draw [
			line-width 5 line-join round line-cap round
		]
		on-down [
			append canvas/draw compose [
				pen (ink)
				line (event/offset) (event/offset)
			]
		]
		on-over [
			if event/down? [
				append canvas/draw event/offset
			]
		]
		react [face/size: face/parent/size - 20x56]
] 'resize
}
			{There is no history to manage: the drawing is the history.}

		step "Keep your work"
			{The picture is a block, and Red reads and writes blocks. So here is the code to save a picture:}
			code {Red [Title: "Paint" Needs: View]

ink: black
file: %picture.txt

view/flags [
	title "Paint"
	space 4x10
	style color: base 26x26 [ink: face/color]
	color black  color red  color orange
	color leaf  color blue
	button 48 "Undo" [clear find/last canvas/draw 'pen]
	button 48 "Save" [save file canvas/draw]
	button 48 "Open" [canvas/draw: load file]
	return
	canvas: base 440x260 white all-over
		draw [
			line-width 5 line-join round line-cap round
		]
		on-down [
			append canvas/draw compose [
				pen (ink)
				line (event/offset) (event/offset)
			]
		]
		on-over [
			if event/down? [
				append canvas/draw event/offset
			]
		]
		react [face/size: face/parent/size - 20x56]
] 'resize
}
			#either config/OS = 'Web [
				{Paint, press *Save*, close the window, run the script again, then press *Open*. In this page, your
					browser keeps the file.}
			][
				{Paint, press *Save*, close the window, run the script again, then press *Open*.}
			]
			{Once it is saved, look inside:}
			try {print copy/part read %picture.txt 200}

		step "It is yours"
			{You have a paint program with colors, undo and files, in thirty lines without any library.}
			{Some ideas to go further:
				- a slider for the width of the lines;
				- a button that draws circles instead of lines;
				- a second color, for the right button of the mouse: `on-alt-down`.}
			task {Choose one of them. The example *Paint* has a slider, if you need a hint.}
	]

	lesson "Catch the stars" "A game, from a basket to a night sky" [
		step "The basket"
			{A game often starts with something that moves. Here is a basket, drawn around its place. The second
				value of the block is this place, and the mouse changes it:}
			code {Red [Title: "Stars" Needs: View]

basket: [
	translate 190x280 [
		pen off fill-pen sienna
		polygon 0x0 60x0 50x26 10x26
	]
]

view/tight [
	title "Catch the stars"
	base 440x320 15.20.60 all-over draw basket on-over [
		basket/2: as-pair event/offset/x - 30 280
	]
]
}
			{No variable for the position, no function to draw: the drawing is a block, and it already contains the
				place.}

		step "A falling star"
			{The star is built in the same way. A timer moves it down, and it starts again from the top, somewhere
				else:}
			code {Red [Title: "Stars" Needs: View]

basket: [
	translate 190x280 [
		pen off fill-pen sienna
		polygon 0x0 60x0 50x26 10x26
	]
]
star: [
	translate 100x-20 [
		pen off fill-pen gold
		polygon 0x-12 3x-4 11x-4 5x2 7x10 0x5
			-7x10 -5x2 -11x-4 -3x-4
	]
]
drawing: compose/only [push (basket) push (star)]

view/tight [
	title "Catch the stars"
	base 440x320 15.20.60 all-over rate 60 draw drawing
		on-over [
			basket/2: as-pair event/offset/x - 30 280
		]
		on-time [
			star/2: star/2 + 0x3
			if star/2/y > 330 [
				star/2: as-pair random 420 -20
			]
		]
]
}
			{`push` draws a block, and then forgets its colors and its movements. So each object lives in its own
				block.}

		step "Seven stars, and a score"
			{Seven stars are seven blocks with the same shape. A star is caught when its place is within the basket:}
			code {Red [Title: "Stars" Needs: View]

shape: [
	pen off fill-pen gold
	polygon 0x-12 3x-4 11x-4 5x2 7x10 0x5
		-7x10 -5x2 -11x-4 -3x-4
]
basket: [
	translate 190x280 [
		pen off fill-pen sienna
		polygon 0x0 60x0 50x26 10x26
	]
]
drawing: compose/only [push (basket)]
stars: []
score: 0

lift-star: function ["Puts it on top" star [block!]][
	star/2: as-pair 10 + random 420 negate random 320
]

loop 7 [
	star: compose/only [translate 0x0 (shape)]
	lift-star star
	append/only stars star
	repend drawing ['push star]
]

move-stars: function [/extern score][
	foreach star stars [
		star/2: star/2 + 0x3
		if within? star/2 basket/2 - 12x12 84x40 [
			score: score + 1
			night/parent/text: rejoin ["Score: " score]
			lift-star star
		]
		if star/2/y > 330 [lift-star star]
	]
]

view/tight [
	title "Catch the stars"
	night: base 440x320 15.20.60 all-over rate 60
		draw drawing
		on-over [
			basket/2: as-pair event/offset/x - 30 280
		]
		on-time [move-stars]
]
}
			task {Change the number of stars, and their speed.}

		step "Three lives"
			{A game needs an end. Each lost star costs a life, and a click starts a new game. The line of the score
				is a text in the drawing, and its content changes:}
			code {Red [Title: "Stars" Needs: View]

shape: [
	pen off fill-pen gold
	polygon 0x-12 3x-4 11x-4 5x2 7x10 0x5
		-7x10 -5x2 -11x-4 -3x-4
]
basket: [
	translate 190x280 [
		pen off fill-pen sienna
		polygon 0x0 60x0 50x26 10x26
	]
]
message: "Click to start"
drawing: compose/only [
	pen white text 12x8 (message)
	push (basket)
]
stars: []
score: 0
lives: 0

loop 7 [
	star: compose/only [translate 0x-20 (shape)]
	append/only stars star
	repend drawing ['push star]
]

lift-star: function ["Puts it on top" star [block!]][
	star/2: as-pair 10 + random 420 negate random 320
]

start-game: function [/extern score lives][
	score: 0
	lives: 3
	foreach star stars [lift-star star]
]

move-stars: function [/extern score lives][
	foreach star stars [
		star/2: star/2 + 0x3
		case [
			within? star/2 basket/2 - 12x12 84x40 [
				score: score + 1
				lift-star star
			]
			star/2/y > 330 [
				lives: max 0 lives - 1
				lift-star star
			]
		]
	]
	clear message
	repend message ["Score " score "    Lives " lives]
	if lives = 0 [append message "  Click to play again"]
]

random/seed now/time/precise

view/tight [
	title "Catch the stars"
	base 440x320 15.20.60 all-over rate 60 draw drawing
		on-over [
			basket/2: as-pair event/offset/x - 30 280
		]
		on-time [if lives > 0 [move-stars]]
		on-down [if lives = 0 [start-game]]
]
}
			{`random/seed` starts the random numbers from the present time. Without it, each game would be the same.}

		step "A night sky"
			{The game is finished, and only the pleasure is left: a moon, some light, stars that fall faster and
				faster, and a ring when you catch one.}
			code {Red [Title: "Stars" Needs: View]

shape: [
	polygon 0x-12 3x-4 11x-4 5x2 7x10 0x5
		-7x10 -5x2 -11x-4 -3x-4
]
basket: [
	translate 190x280 [
		fill-pen linear 210.140.70 110.65.30 0x0 0x26
		polygon 0x0 60x0 50x26 10x26
		fill-pen 235.180.110 box -3x-4 63x3 3
	]
]
ring: [pen 255.230.140.255 circle 0x0 5]
message: "Click to start"
letters: make font! [size: 14 style: 'bold color: white]
stars: []
score: 0
lives: 0

random/seed now/time/precise

drawing: [
	pen off
	fill-pen linear 10.12.40 40.30.90 120.60.99 0x0 0x320
	box 0x0 440x320
	fill-pen 250.245.220 circle 370x60 24
	fill-pen 232.224.195 circle 362x54 6 circle 378x68 4
	fill-pen 255.255.255.110
]
loop 60 [
	place: as-pair random 440 random 260
	repend drawing ['circle place random 1.4]
]
append drawing [fill-pen 255.215.60]
loop 7 [
	star: compose/only [translate 0x-20 (shape)]
	append/only stars star
	repend drawing ['push star]
]
append drawing compose/deep/only [
	push (basket)
	push [fill-pen off line-width 3 push (ring)]
	font letters text 12x8 (message)
]

lift-star: function ["Puts it on top" star [block!]][
	star/2: as-point2D 10 + random 420 negate random 320
]

start-game: function [/extern score lives][
	score: 0
	lives: 3
	foreach star stars [lift-star star]
]

show-ring: function [place [point2D!]][
	ring/2: 255.230.140.0
	ring/4: place
	ring/5: 8
]

move-stars: function [/extern score lives][
	speed: 2 + (score / 15.0)
	foreach star stars [
		star/2/y: star/2/y + speed
		case [
			within? star/2 basket/2 - 12x12 84x40 [
				score: score + 1
				show-ring star/2
				lift-star star
			]
			star/2/y > 330 [
				lives: max 0 lives - 1
				lift-star star
			]
		]
	]
	ring/2: ring/2 + 0.0.0.10
	ring/5: ring/5 + 2
	clear message
	repend message ["Score " score "    Lives " lives]
	if lives = 0 [append message "  Click to play again"]
]

view/tight [
	title "Catch the stars"
	base 440x320 all-over rate 60 draw drawing
		on-over [
			basket/2: as-pair event/offset/x - 30 280
		]
		on-time [if lives > 0 [move-stars]]
		on-down [if lives = 0 [start-game]]
]
}
			{The fourth number of a color is its transparency. It grows at each moment, and the ring vanishes.}
			task {Add a blue star that you must not catch, or keep the best score in a file.}
	]

	lesson "A memory game" "Sixteen cards and one function" [
		step "Sixteen cards"
			{Two copies of eight animals, in any order. A loop writes the sixteen cards in VID, with a new row after
				each four:}
			code {Red [Title: "Memory" Needs: View]

animals: ["🐱" "🐶" "🦊" "🐸" "🐵" "🐷" "🐼" "🦁"]

random/seed now/time/precise
deck: random append copy animals animals

window: [
	title "Memory"
	style card: base 70x70 white font-size 28
]
repeat i 16 [
	append window compose [card (deck/:i)]
	if i // 4 = 0 [append window 'return]
]

view window
}
			{`random` with a block shuffles it. This is a complete deck of cards in one line.}

		step "Turn a card"
			{Now the animal is in the field `extra` of the card, where nobody sees it. A click shows it, and another
				click hides it:}
			code {Red [Title: "Memory" Needs: View]

animals: ["🐱" "🐶" "🦊" "🐸" "🐵" "🐷" "🐼" "🦁"]

random/seed now/time/precise
deck: random append copy animals animals

window: [
	title "Memory"
	style card: base 70x70 teal font-size 28 [
		face/text: unless face/text [face/extra]
		face/color: either face/text [white][teal]
	]
]
repeat i 16 [
	append window compose [card extra (deck/:i)]
	if i // 4 = 0 [append window 'return]
]

view window
}
			{`extra` belongs to you: Red never uses it. It is there for whatever your program wants to keep with a
				widget.}

		step "The rule of the game"
			{The game remembers the cards that are open. With two of them, the next click hides them again, unless
				they are the same:}
			code {Red [Title: "Memory" Needs: View]

animals: ["🐱" "🐶" "🦊" "🐸" "🐵" "🐷" "🐼" "🦁"]
opened:	 []

random/seed now/time/precise
deck: random append copy animals animals

turn-card: function [card [object!]][
	if card/text [exit]
	if 2 = length? opened [
		if opened/1/text <> opened/2/text [
			foreach old opened [
				old/text: none
				old/color: teal
			]
		]
		clear opened
	]
	card/text: card/extra
	card/color: white
	append opened card
]

window: [
	title "Memory"
	style card: base 70x70 teal font-size 28 [
		turn-card face
	]
]
repeat i 16 [
	append window compose [card extra (deck/:i)]
	if i // 4 = 0 [append window 'return]
]

view window
}
			{No timer is needed: the player has all the time to look at the cards.}

		step "Count, win, play again"
			{Count the tries and the pairs, say when it is won, and shuffle the cards for a new game:}
			code {Red [Title: "Memory" Needs: View]

animals: ["🐱" "🐶" "🦊" "🐸" "🐵" "🐷" "🐼" "🦁"]
deck:	append copy animals animals
opened:	[]
tries:	0
found:	0

hide-card: function [card [object!]][
	card/text: none
	card/color: teal
]

start-game: function [/extern tries found][
	tries: 0
	found: 0
	clear opened
	random deck
	repeat i 16 [
		card: board/pane/:i
		card/extra: deck/:i
		hide-card card
	]
	news/text: "Find the pairs"
]

count-try: function [/extern tries found][
	tries: tries + 1
	if opened/1/text = opened/2/text [
		found: found + 1
		opened/1/color: opened/2/color: 255.240.190
	]
	news/text: either found = 8 [
		rejoin ["You won in " tries " tries!"]
	][
		rejoin ["Tries: " tries "   Pairs: " found]
	]
]

turn-card: function [card [object!]][
	if card/text [exit]
	if 2 = length? opened [
		if opened/1/text <> opened/2/text [
			foreach old opened [hide-card old]
		]
		clear opened
	]
	card/text: card/extra
	card/color: white
	append opened card
	if 2 = length? opened [count-try]
]

cards: [
	origin 0x0
	style card: base 66x66 teal font-size 28 [
		turn-card face
	]
]
loop 4 [append cards [card card card card return]]

random/seed now/time/precise

view compose/only [
	title "Memory"
	board: panel (cards)
	return
	news: text 180 font-size 12
	button 100 "New game" [start-game]
	do [start-game]
]
}
			task {Replace the animals with your own pictures, letters or colors. Or make it harder: thirty-six cards.}
	]

	lesson "An address book" "A list, a card, a search and a file" [
		step "The data first"
			{A program like this one begins with its data. A person is a map, and the book is a block of persons:}
			code {Red [Title: "Address book"]

people: [
	#[name: "Nina Olsen" phone: "555-1234" note: "Tea"]
	#[name: "Bob Martin" phone: "555-9876" note: "Boat"]
	#[name: "Zoe Lee" phone: "555-2468" note: "Neighbor"]
]

foreach person people [
	print [person/name "->" person/phone]
]
}
			try {people/2/note}
			try {foreach one people [
	if find one/name "lee" [probe one]
]}

		step "A list and a card"
			{The names on the left, the chosen person on the right:}
			code {Red [Title: "Address book" Needs: View]

people: [
	#[name: "Nina Olsen" phone: "555-1234" note: "Tea"]
	#[name: "Bob Martin" phone: "555-9876" note: "Boat"]
	#[name: "Zoe Lee" phone: "555-2468" note: "Neighbor"]
]

show-list: function [][
	names/data: collect [
		foreach person people [keep copy person/name]
	]
]

show-card: function [person [map!]][
	name/text:	copy person/name
	phone/text:	copy person/phone
	note/text:	copy person/note
]

view/flags [
	title "Address book"
	on-resize [
		names/size/y: face/size/y - 20
		name/size/x: phone/size/x: face/size/x - 180
		note/size: face/size - 180x86
	]
	names: text-list 150x240 on-change [
		show-card pick people face/selected
	]
	below
	name:  field 250
	phone: field 250
	note:  area 250x172
	do [show-list]
] 'resize
}

		step "Change and add"
			{When a field changes, the person changes too. The word `current` holds the person of the card, the same
				one as in the book:}
			code {Red [Title: "Address book" Needs: View]

people: [
	#[name: "Nina Olsen" phone: "555-1234" note: "Tea"]
	#[name: "Bob Martin" phone: "555-9876" note: "Boat"]
	#[name: "Zoe Lee" phone: "555-2468" note: "Neighbor"]
]
current: first people

show-list: function [][
	names/data: collect [
		foreach person people [keep copy person/name]
	]
	row: find/same people current
	names/selected: if row [index? row]
]

show-card: function [person [map!]][
	set 'current person
	name/text:	copy person/name
	phone/text:	copy person/phone
	note/text:	copy person/note
]

rename-person: function [text [string!]][
	current/name: copy text
	row: names/selected
	if row [names/data/:row: copy text]
]

add-person: function [][
	append people make map! [
		name: "New"	phone: ""	note: ""
	]
	set 'current last people
	show-list
	show-card current
]

view/flags [
	title "Address book"
	on-resize [
		names/size/y: face/size/y - 53
		name/size/x: phone/size/x: face/size/x - 180
		note/size: face/size - 180x119
	]
	button "New" [add-person]
	return
	names: text-list 150x247 on-change [
		show-card pick people face/selected
	]
	below
	name: field 250 on-change [
		rename-person face/text
	]
	phone: field 250 on-change [
		current/phone: copy face/text
	]
	note: area 250x181 on-change [
		current/note: copy face/text
	]
	do [show-list show-card current]
] 'resize
}
			{Type in the card: the list follows, letter by letter. A change of one value in `names/data` is enough, and
				its row changes. `find/same` finds the person of the card, even when another one has the same name.}
			task {Add a button `Remove`: `remove find/same people current`, then show the list again.}

		step "Search, and keep"
			{Two more things make it useful: a field to search, and a file. The list shows only the persons that
				match, and the book is saved when the window closes.}
			code {Red [Title: "Address book" Needs: View]

people: [
	#[name: "Nina Olsen" phone: "555-1234" note: "Tea"]
	#[name: "Bob Martin" phone: "555-9876" note: "Boat"]
	#[name: "Zoe Lee" phone: "555-2468" note: "Neighbor"]
]
file: %people.red
if exists? file [people: load file]

shown:	 []
current: first people

show-list: function [][
	clear shown
	foreach person people [
		if any [
			empty? search/text
			find person/name search/text
		][
			append shown person
		]
	]
	names/data: collect [
		foreach person shown [keep copy person/name]
	]
	row: find/same shown current
	names/selected: if row [index? row]
]

draw-badge: function [][
	colors: [crimson teal orange purple navy leaf]
	number: 0
	foreach letter current/name [number: number + letter]
	badge/draw/fill-pen: get pick colors number // 6 + 1
	badge/draw/12: copy/part current/name 1
]

show-card: function [person [map!]][
	set 'current person
	name/text:	copy person/name
	phone/text:	copy person/phone
	note/text:	copy person/note
	draw-badge
]

rename-person: function [text [string!]][
	current/name: copy text
	row: names/selected
	if row [names/data/:row: copy text]
	draw-badge
]

letters: make font! [size: 22 color: white]

view/flags [
	title "Address book"
	on-close [save file people]
	on-resize [
		names/size/y: face/size/y - 53
		name/size/x: phone/size/x: face/size/x - 180
		note/size: face/size - 180x185
	]
	search: field 150 "" hint "Search" on-change [
		show-list
	]
	button "New" [
		append people make map! [
			name: "New"	phone: ""	note: ""
		]
		current: last people
		search/text: copy ""
		show-list
		show-card current
	]
	return
	names: text-list 150x287 on-change [
		show-card pick shown face/selected
	]
	below
	badge: base 56x56 glass draw [
		pen off fill-pen gray circle 28x28 27
		font letters text 18x9 "N"
	]
	name: field 250 on-change [
		rename-person face/text
	]
	phone: field 250 on-change [
		current/phone: copy face/text
	]
	note: area 250x155 on-change [
		current/note: copy face/text
	]
	do [show-list show-card current]
] 'resize
}
			{The badge takes its color from the letters of the name, and its letter is the value number 12 of its
				drawing. This is the size of many programs that people use every day.}
			task {Sort the persons by name, or add their birthday with a `date!`, and show who will be the next one.}
	]

	lesson "A program that talks" "A conversation, with parse and chance" [
		step "Always an answer"
			{In 1966, a program named ELIZA surprised everybody: it could hold a conversation. Its secret was not to
				understand, but to listen. Let's write a small one. First, it always has something to say:}
			code {Red [Title: "Talk"]

others: [
	"I see." "Please go on." "Tell me more."
	"Interesting. And then?" "How do you feel about it?"
]

print "Hello. How are you today? (bye to stop)"
until [
	text: ask "> "
	print random/only others
	text = "bye"
]
}
			{Talk to it for a moment. It is already a little strange.}

		step "Listen to the words"
			{Some words call for an answer. `thru` finds them, and `copy` keeps what comes after, for the question:}
			code {Red [Title: "Talk"]

rules: [
	"I am "	  ["Why are you" "How long have you been"]
	"I feel " ["Do you often feel" "Why do you feel"]
	"I want " ["Why do you want" "What if you never get"]
]
others: ["I see." "Please go on." "Tell me more."]

find-answer: function [text [string!] /local rest][
	foreach [start questions] rules [
		if parse text [thru start copy rest to end][
			question: random/only questions
			return rejoin [question " " rest "?"]
		]
	]
	random/only others
]
}
			try {find-answer "I am tired"}
			try {find-answer "Today I feel good"}
			try {find-answer "I want my cat"}
			try {find-answer "Hmm"}
			{Three rules, and it seems to be interested. But look at the third answer: *my* should be *your*.}

		step "You and me"
			{When it repeats your words, `my` must become `your`. This is a job for `change`, as in the lesson about
				pirates:}
			code {Red [Title: "Talk"]

mirror: #[
	"i" "you"	"me" "you"	"my" "your"	"am" "are"
	"you" "I"	"your" "my"	"are" "am"	"mine" "yours"
]
letter: charset [#"a" - #"z" #"A" - #"Z"]

turn-around: function [text [string!] /local word][
	parse text [
		any [
			change copy word some letter (
				any [select mirror word word]
			)
			| skip
		]
	]
	text
]
}
			try {turn-around "my cat and me"}
			try {turn-around "tired of your questions"}
			try {turn-around "sure that you are my friend"}
			{Simple rules make simple mistakes, and that is a part of the charm.}

		step "A real conversation"
			{Put everything in a window that looks like a phone. Each sentence is a bubble, and the answer comes after a
				short silence, as if someone were thinking.}
			code {Red [Title: "Talk" Needs: View]

mirror: #[
	"i" "you"	"me" "you"	"my" "your"	"am" "are"
	"you" "I"	"your" "my"	"are" "am"	"mine" "yours"
]
rules: [
	"you are " ["What makes you think that I am"]
	"I am "	   ["Why are you" "How long have you been"]
	"I feel "  ["Do you often feel" "Why do you feel"]
	"I want "  ["Why do you want" "What if you get"]
	"I like "  ["What is good about" "Who else likes"]
	"my "	   ["Tell me more about your"]
]
others: [
	"I see." "Please go on." "Tell me more."
	"Interesting. And then?" "How do you feel about it?"
]
letter: charset [#"a" - #"z" #"A" - #"Z"]

turn-around: function [text [string!] /local word][
	parse text [
		any [
			change copy word some letter (
				any [select mirror word word]
			)
			| skip
		]
	]
	text
]

find-answer: function [text [string!] /local rest][
	text: trim/with copy text ".!?"
	foreach [start questions] rules [
		if parse text [thru start copy rest to end][
			question: random/only questions
			rest: turn-around rest
			return rejoin [question " " rest "?"]
		]
	]
	random/only others
]

letters: make font! [size: 11]

add-bubble: function [text [string!] mine? [logic!]][
	foreach bubble next chat/pane [	; the field stays
		bubble/offset/y: bubble/offset/y - 36
	]
	size: as-pair 26 + first size-text/with chat text 28
	left: either mine? [2160 - size/x][1840]
	color: either mine? [150.205.255][226.228.235]
	append chat/pane layout/only compose/deep [
		at (as-pair left 1927) base (size) glass draw [
			pen off fill-pen (color) box 0x0 (size) 12
			font letters text 12x5 (text)
		]
	]
]

random/seed now/time/precise

view/tight/flags [
	title "Talk to me"
	size 400x350
	chat: panel 4000x2000 white font-size 11 [
		at 1840x1965 field 320 font-size 11 focus
			hint "Say something" on-enter [
				unless empty? face/text [
					add-bubble copy face/text yes
					answer: find-answer face/text
					clear face/text
					chat/rate: 0:00:00.8
				]
			]
	] on-time [
		face/rate: none
		add-bubble answer no
	] react [
		face/offset: face/parent/size / 2x1 - 2000x2000
	]
	do [add-bubble "Hello. How are you today?" no]
] 'resize
}
			{The panel is a very large sheet of paper. The window shows the middle of its lower edge, and `react` keeps
				it there when the window changes size.}
			{It understands nothing, and yet you will tell it something. Teach it new rules: each one makes it a little
				wiser.}
			task {Add a rule for `because`, one for `hello`, and one for your favorite subject.}
	]
]
