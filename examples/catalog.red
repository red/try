Red [
	Title: "Description of the examples"
	Notes: "This block is read by GALLERY/LOAD-CATALOG."
]

[
	;-- One picture of 104x80 pixels for each script, 8 per row

	pictures #include-binary %examples/pictures.webp [
		welcome hello values blocks guess form eyes drawing
		house lights quiz sentence parsing turtle chart adventure
		markdown sliders curves tree spline worm picosheet ellipse
		palette bubbles spiral starfield calculator tiles paint todo
		bricks snake clock livecode commits page richtext flappy
		2048
	]

	group "First steps"

	script %welcome.red #include-binary %examples/welcome.red
		title "Welcome"
		about "A window in a dozen lines"
		notes {The block given to `view` is not ordinary code. It is *VID*, a small language made only to describe windows.}
		try {name/text: "Bob"}
		try {size/data: 100%}
		try {1 + 2 * 3}

	script %hello.red #include-binary %examples/hello.red
		title "Hello, world"
		about "Print, compute, repeat"
		notes {`print` accepts a block, and evaluates it. There is no parenthesis and no comma to type.}
		try {now/weekday}
		try {loop 5 [prin "Ho "]}
		try {help print}

	script %values.red #include-binary %examples/values.red
		title "Values of many types"
		about "Dates, colors, prices, files..."
		notes {Red has about fifty types of values, and most of them have their own notation. Data is ready to use as soon
			as you write it.}
		try {type? 10:30}
		try {now - 2000-01-01}
		try {red + 0.80.80}

	script %blocks.red #include-binary %examples/blocks.red
		title "Code is data"
		about "The idea behind everything else"
		notes {The same block can be a list, a program, or a text in a language that you invent. All the dialects of Red
			come from there.}
		try {code: [print "I am a list"]}
		try {length? code}
		try {do code}

	script %guess.red #include-binary %examples/guess.red
		title "Guess the number"
		about "A game in the console"
		notes {`ask` waits for a line in the console. `case` takes the first condition that is true.}
		try {50}

	group "Dialects"

	script %form.red #include-binary %examples/form.red
		title "Order a pizza"
		about "VID, the dialect of windows"
		notes {*VID* describes a window in the order in which you read it. `style` makes a new kind of widget from
			another one.}
		try {olives/data: yes}
		try {spicy/data: 90%}
		try {order}

	script %eyes.red #include-binary %examples/eyes.red
		title "Look at me"
		about "Draw, the dialect of pictures"
		notes {A drawing is a block, so moving something in the picture is only changing a value in the block.}
		try {left-eye/3: 40}
		try {right-eye/3: 10}

	script %drawing.red #include-binary %examples/drawing.red
		title "Draw workshop"
		about "Shapes, gradients, shadows..."
		notes {Pick a sample and change it: the picture follows. This text is not translated, *Draw* reads it as it is.}

	script %richtext.red #include-binary %examples/richtext.red
		title "Text workshop"
		about "Styles, sizes, fonts, colors..."
		notes {*Rich text* is the dialect of texts with styles. A word such as `bold` applies to the block that follows it.
			Change the sample, or pick another one.}
		try {page/data}
		try {page/data/2: 40}

	script %house.red #include-binary %examples/house.red
		title "Talk to the house"
		about "Sentences typed in the console"
		notes {Run it, then try the sentences under the console, or type yours. Even an ordinary function can read like English.}
		try {turn on the kitchen}
		try {turn on the lights}
		try {turn off the bedroom}

	script %lights.red #include-binary %examples/lights.red
		title "Traffic light"
		about "A behavior written as a table"
		notes {Four lines describe what the light does. `parse` reads them in the running program: the description is not
			translated to code first.}
		try {enter 'go}

	script %quiz.red #include-binary %examples/quiz.red
		title "Quiz"
		about "Questions with their own notation"
		notes {Whoever writes the questions does not need to read the program.}
		try {length? quiz}

	script %sentence.red #include-binary %examples/sentence.red
		title "Draw with words"
		about "Parse understands, Draw paints"
		notes {*Parse* describes what to read, not how to read it. One rule is enough to understand these sentences.}
		try {read-words "9 big gold stars"}
		try {probe drawing}

	script %parsing.red #include-binary %examples/parsing.red
		title "Parse workshop"
		about "Try rules on your own texts"
		notes {*Parse* does the work of regular expressions, and more: rules have names, and a rule can use itself.}

	script %turtle.red #include-binary %examples/turtle.red
		title "Turtle"
		about "A small language, with its loops"
		notes {The rule for `repeat` calls the rule that contains it: this is all it takes to nest loops.}

	script %chart.red #include-binary %examples/chart.red
		title "Charts"
		about "One dialect produces another one"
		notes {`parse` reads the description of the chart, and writes a drawing for the dialect *Draw*.}

	script %adventure.red #include-binary %examples/adventure.red
		title "The golden key"
		about "A game that reads English"
		notes {The game is played in the console. One rule of *Parse* understands `take the lamp` and `please go north`.}
		try {take the lamp}
		try {go north}
		try {look}

	script %markdown.red #include-binary %examples/markdown.red
		title "Markdown viewer"
		about "Parse in, rich text out"
		notes {A few rules describe the format. Each one writes a part of the *rich text*, the dialect of texts with
			styles.}

	group "Reactive programming"

	script %sliders.red #include-binary %examples/sliders.red
		title "Color mixer"
		about "No event to handle"
		notes {A *reaction* is evaluated again each time a value that it uses changes. There is nothing else to write.}
		try {r/data: 100%}
		try {box/color}

	script %curves.red #include-binary %examples/curves.red
		title "Curves"
		about "Type a formula, see it move"
		notes {The text becomes a function while you type it. The slider changes `a`, and a larger window shows more of the
			curve.}
		try {formula/text: "sin (x * x) * a"}
		try {formula/text: "x * sin x * a"}

	script %tree.red #include-binary %examples/tree.red
		title "A tree"
		about "Two sliders, 500 branches"
		notes {A function that calls itself writes the drawing. The reaction starts it again when a slider moves.}
		try {left/data: 60%}

	script %spline.red #include-binary %examples/spline.red
		title "Spline"
		about "Drag the points of a curve"
		notes {The word `loose` is enough to make a face that the mouse can move. The curve is a reaction, so it follows.}
		try {p1/offset: 200x20}

	script %worm.red #include-binary %examples/worm.red
		title "Worm"
		about "24 relations, one ball to drag"
		notes {`react/link` creates a relation between two objects. Each ball follows the next one: drag the red one.}

	script %picosheet.red #include-binary %examples/picosheet.red
		title "Picosheet"
		about "A spreadsheet in a page of code"
		notes {`parse` turns each formula into Red code, and `react` keeps it up to date. Click on a cell to change it.}
		try {B2/data: 10}
		try {probe F2/extra/old}

	group "Graphics"

	script %ellipse.red #include-binary %examples/ellipse.red
		title "Ellipse"
		about "Two rotations, one in the other"
		notes {The transformations of Draw can be nested. The timer only changes two angles in the drawing.}

	script %palette.red #include-binary %examples/palette.red
		title "Palette"
		about "Code that writes a window"
		notes {The name of a color is a word whose value is a tuple. The script finds them all, then `collect` writes the
			description of the window, which is only a block.}

	script %bubbles.red #include-binary %examples/bubbles.red
		title "Bubbles"
		about "80 gradients on their way up"
		notes {The script keeps the place of each bubble in the drawing, and changes it sixty times per second.}

	script %spiral.red #include-binary %examples/spiral.red
		title "Spiral tides"
		about "One line of 360 points"
		notes {A timer empties the drawing, then writes the 360 points of the line again.}

	script %starfield.red #include-binary %examples/starfield.red
		title "Starfield"
		about "Fly between the stars"
		notes {Move the mouse from left to right to go faster.}

	group "Games and apps"

	script %calculator.red #include-binary %examples/calculator.red
		title "Calculator"
		about "A whole app in ten lines"
		notes {`style` defines the button once, with what it does. The rest is the picture of the calculator.}
		try {f/data: math [1 + 2 * 3]}

	script %tiles.red #include-binary %examples/tiles.red
		title "Tile game"
		about "The puzzle of the 15 tiles"
		notes {There is no table with the places of the tiles: the window itself is the state of the game. Once it runs,
			the line under the console mixes the tiles: it clicks on 999 of them.}
		try {loop 999 [do-actor random/only empty/parent/pane none 'click]}

	script %paint.red #include-binary %examples/paint.red
		title "Paint"
		about "A drawing is a list"
		notes {`Undo` removes the end of the list. Look at the list after you painted something.}
		try {probe canvas/draw}
		try {length? canvas/draw}

	script %todo.red #include-binary %examples/todo.red
		title "To do"
		about "Data saved as it is"
		notes {The file contains a block of Red, so there is no format to choose and nothing to convert. It is still there
			at your next visit.}
		try {print read %todo.txt}

	script %bricks.red #include-binary %examples/bricks.red
		title "Bricks"
		about "The game is one drawing"
		notes {Move the mouse in the window. The bricks that you break are removed from the drawing, and that is all.}
		try {length? bricks}
		try {speed: 2x-3}

	script %snake.red #include-binary %examples/snake.red
		title "Snake"
		about "A block of places that moves"
		notes {Use the arrow keys. While you play, the console can still look at the snake, or change it.}
		try {snake}
		try {canvas/rate: 20}

	script %flappy.red #include-binary %examples/flappy.red
		title "Flappy Red"
		about "One key, and some gravity"
		notes {Click, or press any key, to fly. The bird falls a bit faster at each step: a line of code is all the gravity
			that it needs.}
		try {score}
		try {tilt/2: 180}

	script %2048.red #include-binary %examples/2048.red
		title "2048"
		about "Four moves, one function"
		notes {Use the arrow keys, or drag on the board. Two equal numbers that meet become one.}
		try {board}
		try {board/1: 1024 show-board}

	script %clock.red #include-binary %examples/clock.red
		title "Eve-style clock"
		about "Live coding, with its editor"
		notes {Change a number or a color in the window: the clock follows at once.}

	script %livecode.red #include-binary %examples/livecode.red
		title "Live coding"
		about "An interface as you type it"
		notes {The text is loaded, then given to the function `layout`, after each key: this takes one line of code.}

	script %commits.red #include-binary %examples/commits.red
		title "Last commits"
		about "From the network to a list"
		notes {Reads the last changes made to Red, from GitHub. Double-click on a line to see its page.}

	script %puppies.red #include-binary %examples/puppies.red
		title "Puppy finder"
		about "JSON and pictures in one line"
		notes {The first `load` reads the data of a site, which holds the address of a picture. The second one reads this picture.}
		icon [
			pen off fill-pen 255.214.140 box 0x0 52x40
			fill-pen 128.76.42
			ellipse 18x20 16x13 circle 14x18 3.6 circle 22x11 3.6 circle 30x11 3.6 circle 38x18 3.6
		]

	script %camera.red #include-binary %examples/camera.red
		title "Camera"
		about "A widget like the others"
		icon [
			pen off fill-pen 38.70.83 box 0x0 52x40
			fill-pen white box 12x12 40x31 4 box 20x8 32x14 2
			fill-pen 38.70.83 circle 26x21 7
			fill-pen 233.196.106 circle 26x21 4
		]
		notes #either config/OS = 'Web [
			{Your browser asks for your permission first. The pictures stay in this page.}
		][
			{Shows what your camera sees. The pictures stay in this program.}
		]

	script %page.red #include-binary %examples/page.red
		title #either config/OS = 'Web ["This page"]["This program"]
		about "Its own code, in Red"
		notes {The lists, the editor, the console, the lessons and the floor of the home page: all of it is Red code, compiled to one file.}
		try {names}
		try {length? names}
]
