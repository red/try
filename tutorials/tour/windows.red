Red [
	Title: "The tour, chapter: Windows"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter windows "Windows" "Widgets, events and layouts"

	lesson "Your first window" "VID, the dialect of user interfaces" [
		step "One line"
			{`view` opens a window. Its block is written in a dialect called *VID*.}
			try {view [text "Hello"]}
			{Name the widgets one after the other. What follows a name describes it, in any order: a text, a size, a
				color, a style...}
			try {view [
	text "Hello" yellow 200x40 center bold
]}

		step "Put widgets in order"
			{VID reads the block from start to end. `below` puts the next widgets in a column, `across` puts them in
				a row, and `return` starts a new one.}
			code {Red [Title: "A form" Needs: View]

view [
	title "A form"
	below
	text "Your name"
	field 200
	check "I am new here" yes
	across
	button "OK"
	button "Cancel"
]
}
			task {Add `slider 200` after the check box. Then give a color to the window: write `backdrop pink` after
				its title.}

		step "Actions"
			{A block after a widget is its action: this one is ordinary code. A name with a colon, before the
				widget, lets you use it later.}
			code {Red [Title: "Actions" Needs: View]

view [
	title "Actions"
	below
	name: field 200 "Nina"
	button "Say hello" [
		print ["Hello" name/text]
	]
]
}
			{Keep the window open, and change it from the console. It is alive:}
			try {name/text: "Bob"}
			try {name/color: pink}
			try {name/size/x: 100}

		step "Styles"
			{`style` makes a new kind of widget from another one. In an action, `face` is the widget that was used.}
			code {Red [Title: "Styles" Needs: View]

view [
	title "Keys"
	style key: button 50x50 bold font-size 16 [
		append screen/text face/text
	]
	key "1" key "2" key "3" return
	key "4" key "5" key "6" return
	key "7" key "8" key "9" return
	screen: text 170x40 font-size 18 ""
]
}
			task {Add a key that clears the screen. Its action is `clear screen/text`.}

		step "Other events"
			{The action answers to the main event of a widget. For the other events, write `on-`, then the name of
				the event.}
			code {Red [Title: "Events" Needs: View]

view [
	title "Events"
	below
	base 280x160 all-over
		on-over [place/text: form event/offset]
		on-down [face/color: red]
		on-up   [face/color: gray]
	place: text 280 "Move the mouse over the square"
]
}
			{`event` describes what happened: a position here, a key or a picked line for other events.}

		step "Time"
			{`rate` gives a timer to a widget: `rate 10` means ten times per second, and `rate 0:0:2` every two
				seconds. Each time, Red evaluates the block that follows `on-time`.}
			code {Red [Title: "Countdown" Needs: View]

count: 10

view [
	title "Countdown"
	text 220x80 center font-size 48 "10" rate 1 on-time [
		count: count - 1
		face/text: form count
		if count = 0 [
			face/text: "Go!"
			face/rate: none
		]
	]
]
}
			task {Make it start from 5, twice as fast.}

		step "Code that writes a window"
			{The block of `view` is a block like the others, so a loop can write it.}
			code {Red [Title: "Rainbow" Needs: View]

view/tight collect [
	keep [title "Rainbow"]
	foreach color [red orange yellow green blue purple][
		keep compose [base 60x160 (color)]
	]
]
}
			{This is why Red needs no template language, and no designer that generates files.}
			task {Replace `base 60x160 (color)` with `button (form color)`.}
	]

	lesson "Choose a widget" "To write, to choose, to measure, to group" [
		step "Write"
			{A `field` has one line, an `area` has many. `hint` shows what is expected, `password` hides the letters.}
			code {Red [Title: "Write" Needs: View]

view [
	title "Write"
	below
	field 260 hint "Your name"
	field 260 password hint "Your secret"
	field 260 "12" on-change [
		probe face/data
	]
	area 260x80 wrap "As many lines as you like"
]
}
			{`text` is what you typed, and `data` is the value that Red reads in it. In the third field, type `$5`, then
				`10:30`, then `[a b]`, and look at the console.}

		step "Choose"
			{One answer or several, always visible or not: each question has its widget.}
			code {Red [Title: "Choose" Needs: View]

view [
	title "Choose"
	radio "Tea" yes  radio "Coffee"  radio "Juice"
	return
	check "Sugar" [print ["Sugar:" face/data]]
	check "Milk"  [print ["Milk:" face/data]]
	return
	drop-list data ["small" "medium" "large"] select 2 [
		print ["Size:" face/selected]
	]
	return
	text-list 240x70 data ["Now" "Later" "Tomorrow"] [
		print pick face/data face/selected
	]
]
}
			{In a list, `data` holds the lines and `selected` is the number of the chosen one. `pick` gives its text.}
			task {Print the text of the size instead of its number.}

		step "Measure"
			{A `slider` gives a percentage, and a `progress` bar shows one.}
			code {Red [Title: "Measure" Needs: View]

view [
	title "Measure"
	below
	slider 280 40% [
		level/data: face/data
		value/text: form round/to face/data 1%
	]
	level: progress 280 40%
	value: text 280 font-size 18 "40%"
]
}

		step "Pick a day"
			{A `calendar` gives a date, ready for calculations:}
			code {Red [Title: "Pick a day" Needs: View]

view [
	title "How long?"
	below center
	calendar [
		days: face/data - now/date
		answer/text: rejoin ["In " days " days"]
	]
	answer: text 160 center "Pick a day"
]
}
			task {Say "Too late!" when the day is in the past.}

		step "Put them in groups"
			{A `group-box` has a border and a title. A `tab-panel` has one page per name. Both contain a block of
				widgets.}
			code {Red [Title: "Settings" Needs: View]

view [
	title "Settings"
	tab-panel 300x160 [
		"Sound" [
			below
			check "Music" yes
			check "Effects" yes
			slider 200 70%
		]
		"Colors" [
			group-box "Look" [
				radio "Light" yes  radio "Dark"
			]
		]
		"About" [
			text 200 "Version 1.0"
		]
	]
]
}
			task {Add a page "Player", with a field for the name.}
	]

	lesson "Everything in its place" "Rows, columns, panels and free places" [
		step "Rows and columns"
			{The widgets go to the right, until `return` starts another row. After `below`, they go down, and `return`
				starts another column.}
			code {Red [Title: "Cards" Needs: View]

view [
	title "Cards"
	style card: base 50x50 crimson bold font-size 18
	card "1" card "2" card "3"
	return
	card "4" card "5"
	below
	card "6" card "7"
]
}
			task {Put `below` at the start of the block, before the style, and see where the numbers go.}

		step "Lines and centers"
			{In a row, `top`, `middle` or `bottom` puts the widgets on the same line. In a column, use `left`,
				`center` or `right`.}
			code {Red [Title: "Centers" Needs: View]

view [
	title "Centers"
	across middle
	base 40x40 gold
	base 40x100 orange
	base 40x20 brick
	return
	below center
	base 60x20 olive
	base 140x20 leaf
	button "Middle"
]
}

		step "Room between them"
			{`space` is the room between the widgets, and `origin` the margin around them. `pad` moves the next one,
				forwards or backwards. With `view/tight`, there is no room at all.}
			code {Red [Title: "Upside down" Needs: View]

view [
	title "Upside down"
	origin 30x30 space 4x4
	style stone: base 60x24 brick
	stone stone stone return
	pad 32x0
	stone stone return
	pad 64x0
	stone
]
}
			task {This pyramid stands on its head. Turn it over, then add a fourth row.}

		step "Panels"
			{A `panel` is a small window in the window: it starts its own rows. With a number, it becomes a table
				with this number of columns.}
			code {Red [Title: "Panels" Needs: View]

view [
	title "New contact"
	panel 2 [
		text 60 "Name"   field 140
		text 60 "Town"   field 140
		text 60 "Phone"  field 140
	]
	panel [
		below
		button 80 "Save"
		button 80 "Cancel"
	]
]
}

		step "Anywhere"
			{`at` puts the next widget at a precise place. Widgets can cover other ones: the last one is on top.}
			code {Red [Title: "Anywhere" Needs: View]

view [
	title "Anywhere"
	size 300x200
	at 0x0     base 300x120 sky
	at 0x120   base 300x80 leaf
	at 220x20  base 50x50 gold
	at 60x70   base 90x80 brick
	at 95x110  base 20x40 brown
]
}
			task {Give this house a window and a chimney.}

		step "A chessboard"
			{For a table with 64 squares, let a loop write the block:}
			code {Red [Title: "Chessboard" Needs: View]

pieces: "♜♞♝♛♚♝♞♜"

view/tight collect [
	keep [
		title "Chessboard"
		style square: base 40x40 font-size 22
			font-name "Segoe UI Symbol"
	]
	repeat row 8 [
		repeat column 8 [
			color: pick [linen tanned] even? row + column
			sign: switch/default row [
				1 8 [form pieces/:column]
				2 7 ["♟"]
			][""]
			keep compose [square (color) (sign)]
		]
		keep 'return
	]
]
}
			task {The pieces of the last two rows should be white. In VID, the first color of a widget is for the
				back, and the second one for the letters: `square (color) white (sign)`.}
	]

	lesson "Keys and mouse" "Follow what the visitor does" [
		step "Which key?"
			{A widget receives the keys when it has the focus. `event/key` is a character, or a word for the special
				keys.}
			code {Red [Title: "Which key?" Needs: View]

view/tight [
	title "Which key?"
	base 300x120 white black font-size 24 "Press a key"
		focus
		on-key [face/text: mold event/key]
]
}
			{Try letters, Escape, Enter, the arrows and F2.}

		step "Walk"
			{A block says what each arrow does. The other keys are not in it, so nothing happens.}
			code {Red [Title: "Walk" Needs: View]

steps: [left -10x0 right 10x0 up 0x-10 down 0x10]

view [
	title "Walk"
	size 300x200
	at 140x90 base 20x20 red focus on-key [
		if step: select steps event/key [
			face/offset: face/offset + step
		]
	]
]
}
			task {Let the letters `w`, `a`, `s` and `d` do the same.}

		step "Follow the mouse"
			{Normally, `on-over` comes when the mouse enters a widget, and when it leaves it. `all-over` asks for every
				move.}
			code {Red [Title: "Follow" Needs: View]

view/tight [
	title "A yo-yo"
	base 320x220 white all-over draw [
		pen gray
		rope: line 160x0 160x100
		pen off fill-pen crimson
		ball: circle 160x100 14
	] on-over [
		rope/3: event/offset
		ball/2: event/offset
	]
]
}
			{The drawing is a block, so moving the ball is changing two values. The next chapter is about drawings.}

		step "All the buttons"
			{A mouse can do more than one click.}
			code {Red [Title: "All the buttons" Needs: View]

view/tight [
	title "All the buttons"
	base 320x160 gold black font-size 18 "Click, turn..."
		on-down      [face/text: "Left button"]
		on-alt-down  [face/text: "Right button"]
		on-dbl-click [face/text: "Twice!"]
		on-wheel [
			face/text: rejoin ["Wheel: " event/picked]
		]
]
}
			task {Change the size of the letters with the wheel. `face/font/size` is an integer, so add `to integer!
				event/picked` to it.}

		step "Catch me"
			{A small game with what you know: a target, a timer and a counter.}
			code {Red [Title: "Catch me" Needs: View]

random/seed now/time/precise
score: 0

view [
	title "Catch me"
	size 400x260
	backdrop white
	at 10x10 points: text 200 white "Score: 0"
	at 180x110 base 40x40 red rate 1 on-time [
		face/offset: random 360x220
	] on-down [
		score: score + 1
		points/text: rejoin ["Score: " score]
		face/offset: random 360x220
	]
]
}
			task {Make it harder: at each point, the target loses two pixels. Its size is `face/size`.}
	]

	lesson "Faces are objects" "What a window is made of" [
		step "Look at one"
			{A widget is an object, called a *face*. This window stays open while you talk to it:}
			code {Red [Title: "A face" Needs: View]

view [
	title "A face"
	size 260x100
	at 80x35 ok: button "OK" 100x30 [print "Pressed"]
]
}
			try {ok/type}
			try {ok/size}
			try {ok/text: "Really?"}
			try {ok/offset: 10x10}
			try {ok/enabled?: false}
			{There is no function to learn: change a field, and the window follows.}

		step "A family"
			{A window is a face too. Its children are in a block, `pane`, and each child knows its `parent`.}
			code {Red [Title: "Family" Needs: View]

view [
	title "Family"
	button "One"
	field "Two"
	panel sky [button "Three" text "Four"]
	last-one: check "Five"
]
}
			try {window: last-one/parent}
			try {length? window/pane}
			try {foreach face window/pane [
	print [face/type face/text]
]}
			{`foreach-face` visits everybody, the grandchildren too:}
			try {foreach-face window [
	face/color: random white
]}

		step "Add and remove"
			{`pane` is a block, so all the functions of the blocks work with it.}
			code {Red [Title: "Add and remove" Needs: View]

view [
	title "Add and remove"
	button "Add" [
		append ground/pane layout/only compose [
			at (random 260x130) base 50x50 (random white)
		]
	]
	button "Remove" [take/last ground/pane]
	button "Remove all" [clear ground/pane]
	return
	ground: panel 310x180 white []
]
}
			{`layout` makes faces from a VID block, without showing them. With `/only`, it returns them in a block,
				ready to be added somewhere.}
			try {length? ground/pane}

		step "Without VID"
			{VID only writes objects for you. This is the same thing by hand:}
			code {Red [Title: "By hand" Needs: View]

ok: make face! [
	type: 'button
	text: "By hand"
	offset: 60x40
	size: 120x30
	actors: object [
		on-click: func [face [object!] event [event!]][
			print "You see, no magic"
		]
	]
]

view make face! [
	type: 'window
	text: "Without VID"
	size: 240x110
	pane: reduce [ok]
]
}
			{Would you like to do this every day? It is the reason why Red has dialects.}
	]

	lesson "Windows that change size" "The content follows the window" [
		step "Let it change"
			{A window keeps its size, unless you ask otherwise with the flag `resize`. Pull its corner, or use the
				button next to the cross:}
			code {Red [Title: "Resize" Needs: View]

view/flags [
	title "Resize"
	text 240x100 font-size 20 react [
		face/text: form face/parent/size
	]
] 'resize
}
			{`face/parent` is the window, and `react` gives a rule to the text. Red applies it again each time the size
				changes. The chapter *Reactions* says more about these rules.}

		step "Fill the window"
			{The text takes all the room, except a margin of 10 pixels on each side:}
			code {Red [Title: "Notepad" Needs: View]

view/flags [
	title "Notepad"
	area 300x180 wrap focus "Write something" react [
		face/size: face/parent/size - 20x20
	]
] 'resize
}

		step "Stay in a corner"
			{A button must keep its size and follow the corner. The numbers are the distances to this corner.}
			code {Red [Title: "In the corner" Needs: View]

view/flags [
	title "In the corner"
	size 320x210
	at 10x10 area 300x155 wrap react [
		face/size: face/parent/size - 20x55
	]
	at 230x175 button 80x25 "OK" react [
		face/offset: face/parent/size - 90x35
	]
] 'resize
}
			task {Add a button "Cancel" on the left of the first one, and let it follow too.}

		step "Share the room"
			{Two lists, and each one takes a half of the window. One rule can place both:}
			code {Red [Title: "Two halves" Needs: View]

view/flags [
	title "Two halves"
	size 320x200
	at 10x10 cats: text-list 145x180 data ["Felix" "Tom"]
	at 165x10 dogs: text-list 145x180 data ["Rex" "Max"]
	react [
		half: cats/parent/size - 30x20 / 2x1
		cats/size: dogs/size: half
		dogs/offset: half * 1x0 + 20x10
	]
] 'resize
}
			{View has no secret rule that stretches the widgets. You decide, in two or three lines.}
	]

	lesson "Menus and other windows" "Menu bars, questions, two windows" [
		step "A menu bar"
			{A menu is a block: each text comes with the word that your program receives, or with the block of
				another menu. `---` draws a line.}
			code {Red [Title: "A menu" Needs: View]

main-menu: [
	"Color" ["Red" red "Green" leaf "Blue" sky]
	"Window" ["Say hello" hello --- "Close" bye]
]

view/options [
	title "A menu"
	size 320x180
	on-menu [
		switch/default event/picked [
			hello [print "Hello!"]
			bye   [unview]
		][
			face/color: get event/picked
		]
	]
][menu: main-menu]
}
			{Here, the word of a color gives its value directly. That is why this menu needs no code for each color.}
			task {Add two colors to the menu. You only have to change the block.}

		step "The right button"
			{Any widget can have its own menu. It comes with the right button of the mouse.}
			code {Red [Title: "The right button" Needs: View]

view [
	title "The right button"
	size 320x200
	at 20x20 base 120x80 crimson white "Right click"
	with [
		menu: ["Bigger" big "Smaller" small "Color" paint]
	] on-menu [
		switch event/picked [
			big   [face/size: face/size + 20]
			small [face/size: face/size - 20]
			paint [face/color: random white]
		]
	]
]
}
			{`with` evaluates some code in the face. It gives access to all its fields, also to those that have no
				word in VID.}

		step "Ask a question"
			{A `modal` window blocks the other ones until it is closed. A function can hide it, and return the answer:}
			code {Red [Title: "Question" Needs: View]

ask-user: function [question [string!]][
	answer: no
	view/flags [
		title "Question"
		text 200 question return
		button "Yes" [answer: yes  unview]
		button "No" [unview]
	] 'modal
	answer
]

view [
	title "Editor"
	size 260x120
	at 65x45 button 130 "Delete everything" [
		if ask-user "Are you sure?" [print "Deleted!"]
	]
]
}
			{`view` waits for the end of its window. So the function continues only when there is an answer.}

		step "Two windows"
			{With `view/no-wait`, the script goes on at once, and opens another window. Each one can change the other.}
			code {Red [Title: "Two windows" Needs: View]

view/no-wait [
	title "Page"
	size 380x260
	at 20x20 page: base 340x220 white
]

view [
	title "Colors"
	style paint: base 40x30 [page/color: face/color]
	paint red  paint gold  return
	paint leaf paint sky
]
}
			{Click on the colors. The small window can be moved by its title, as on your desktop.}
			task {Add a slider under the colors. It changes the width of the page: `page/size/x: to integer! 340 *
				face/data`.}
	]

	lesson "Drag and drop" "Take things with the mouse" [
		step "One word"
			{`loose` lets the user move a widget. It cannot leave the window.}
			code {Red [Title: "Loose" Needs: View]

view [
	title "Loose"
	size 340x220
	style card: base 60x80 white red font-size 28 loose
	at 30x40  card "♥"
	at 110x40 card "♦"
	at 190x40 card "♥"
]
}
			{Put the first card over the second one: it slides under it. The last widget of the block is always on top.}

		step "On top"
			{The order of the widgets is the order of the block `pane`. When you take a card, this one puts itself
				at the end:}
			code {Red [Title: "On top" Needs: View]

view [
	title "On top"
	size 340x220
	style card: base 60x80 white red font-size 28 loose
		on-down [
			cards: face/parent/pane
			move find cards face tail cards
		]
	at 30x40  card "♥"
	at 110x40 card "♦"
	at 190x40 card "♥"
]
}

		step "On a rail"
			{`on-drag` comes at each move, and it can correct the place.}
			code {Red [Title: "A rail" Needs: View]

view [
	title "A rail"
	size 340x140
	at 20x68 base 300x4 silver
	at 20x50 base 30x40 crimson loose on-drag [
		face/offset/y: 50
		place/text: form to integer! face/offset/x
	]
	at 20x100 place: text 300 "20"
]
}
			task {Let it stop only every 20 pixels: `face/offset/x: round/to face/offset/x 20`.}

		step "Drop it in the box"
			{`on-drop` comes when the button of the mouse goes up. `overlap?` tells if two faces touch each other.}
			code {Red [Title: "Tidy up" Needs: View]

view [
	title "Tidy up"
	size 360x240
	backdrop beige
	at 200x130 bin: base 140x90 brown white "Toys:"
	style toy: base 44x44 glass font-size 26 loose
	on-drop [
		if overlap? face bin [
			face/visible?: false
			append bin/text face/text
		]
	]
	at 20x20  toy "🚗"
	at 120x50 toy "⚽"
	at 40x120 toy "🎲"
	at 250x30 toy "🎸"
]
}

		step "A puzzle"
			{Each piece knows the place that it must reach. When you drop it near this place, it jumps there and stays.}
			code {Red [Title: "Puzzle" Needs: View]

view [
	title "Puzzle"
	size 360x220
	backdrop white
	style shape: base 60x60 glass
	style piece: shape loose on-drop [
		if 25 > distance? face face/extra [
			face/offset: face/extra/offset
			face/options/drag-on: none
		]
	]
	at 40x130  one: shape draw [
		pen off fill-pen silver circle 30x30 28
	]
	at 150x130 two: shape draw [
		pen off fill-pen silver box 2x2 58x58
	]
	at 260x130 three: shape draw [
		pen off fill-pen silver triangle 30x2 58x58 2x58
	]
	at 260x20  piece extra one draw [
		pen off fill-pen crimson circle 30x30 28
	]
	at 40x20   piece extra two draw [
		pen off fill-pen gold box 2x2 58x58
	]
	at 150x20  piece extra three draw [
		pen off fill-pen leaf triangle 30x2 58x58 2x58
	]
]
}
			{`extra` is a free field in each face, for your own data. Here it holds another face.}
			task {Print "Well done!" when the three pieces are in place. You need a counter.}
	]

	lesson "Rich text" "Several styles in one text" [
		step "A few marks"
			{A widget `rich-text` can mix styles. Its data is a block of texts and marks: `b` is bold until `/b`, `i` is
				italic, `u` underlined, `s` crossed out.}
			code {Red [Title: "Rich text" Needs: View]

view [
	title "Rich text"
	rich-text 300x60 font-size 14 data [
		"Red is " b "small" /b ", " i "fast" /i " and "
		u "friendly" /u ", not " s "boring" /s "."
	]
]
}
			{A block after a mark saves the closing one: `b ["small"]` is the same.}

		step "Colors and sizes"
			{A color is a mark too. `bg` is the color behind the text, and `f` the size or the font.}
			code {Red [Title: "Colors" Needs: View]

view [
	title "Colors"
	rich-text 300x90 font-size 14 data [
		"Some " red ["red"] ", some " leaf [b "green" /b]
		", " bg yellow ["a marker"] ", "
		f 28 ["BIG"] " and " f 9 ["small"] "."
	]
]
}

		step "Written by a loop"
			{Of course, code can write this block. Here, each letter has its own color:}
			code {Red [Title: "Rainbow" Needs: View]

colors: [red orange gold leaf blue purple]

view [
	title "Rainbow"
	rich-text 320x60 bold font-size 24 data collect [
		repeat i length? message: "Red loves colors" [
			keep pick colors i - 1 // 6 + 1
			keep form message/:i
		]
	]
]
}
			task {Use your own words, and only three colors. Which number must change too?}

		step "Find the letter"
			{`offset-to-caret` tells which letter is under the mouse. With this, a text can have links.}
			code {Red [Title: "Letters" Needs: View]

view [
	title "Letters"
	rich-text 300x60 font-size 18 "Click on any letter"
	on-down [
		letter: offset-to-caret face event/offset
		face/data: reduce [as-pair letter 1 'bold red]
	]
]
}
			{This is the other way to write the styles: a pair with the place and the length, then the styles for
				this part.}
	]

	lesson "Your own widgets" "A style, a drawing, some events" [
		step "A big button"
			{A `box` is an empty widget. Give it a drawing and some events, and it becomes something new:}
			code {Red [Title: "A big button" Needs: View]

view [
	title "Do not press!"
	style big-button: box 140x140 draw [
		pen off
		fill-pen 120.10.20
		circle 70x76 60
		fill-pen red
		circle 70x64 60
	] on-down [
		face/draw/11: 70x72
	] on-up [
		face/draw/11: 70x64
		print "Boom!"
	]
	big-button
]
}
			{`face/draw/11` is the eleventh value of the drawing: the center of the second circle. In a style, a
				word in the drawing would be shared by all the widgets, but each one has its own copy of the block.}
			task {Add two other buttons in the window.}

		step "A switch"
			{`extra` holds the state of the widget. The action changes it, and then the drawing. After a name like
				`fill-pen`, a path gives the value that follows it.}
			code {Red [Title: "Switches" Needs: View]

view [
	title "Switches"
	across middle
	style switch-box: box 60x34 extra off draw [
		pen off
		fill-pen silver
		box 0x0 60x34 17
		fill-pen white
		circle 17x17 13
	][
		face/extra: not face/extra
		set [color place] pick [
			[0.160.80 43x17]
			[192.192.192 17x17]
		] face/extra
		face/draw/fill-pen: color
		face/draw/circle: place
	]
	switch-box  text 140 "Heating"  return
	switch-box  text 140 "Lights"
]
}
			task {Print "on" or "off" when a switch changes.}

		step "Five stars"
			{This one receives a number from 1 to 5: the place of the mouse says how many stars.}
			code {Red [Title: "Stars" Needs: View]

view [
	title "Your opinion"
	style stars: base 150x40 white orange font-size 26
		"☆☆☆☆☆" on-down [
		count: min 5 1 + to integer! event/offset/x / 30
		face/text: append/dup copy "" "★" count
		append/dup face/text "☆" 5 - count
	]
	across middle
	text 60 "Food"  stars return
	text 60 "Music" stars
]
}

		step "A gauge"
			{`init` is evaluated once for each new widget, when its options are known. The words `text`, `data` or
				`draw` are the fields of the widget.}
			code {Red [Title: "Gauges" Needs: View]

view [
	title "Gauges"
	style gauge: box 90x90 font-size 14 init [
		text: form data
		draw: compose [
			line-width 8
			pen silver
			arc 45x45 38x38 135 270
			pen (color)
			arc 45x45 38x38 135 (270.0 * data)
		]
		color: none
	]
	gauge 80% leaf
	gauge 45% orange
	gauge 10% red
]
}
			{Three words and a number are now enough for a new gauge. Your own widgets are words of VID, like the
				others.}
	]
]
