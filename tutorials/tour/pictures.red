Red [
	Title: "The tour, chapter: Pictures"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter pictures "Pictures" "Shapes, light and movement"

	lesson "Pictures in words" "Draw, the dialect of graphics" [
		step "Shapes"
			{A widget can have a drawing: `draw`, followed by a block in the dialect *Draw*. A position is a value like
				`150x100`.}
			code {Red [Title: "Shapes" Needs: View]

view/tight [
	title "Shapes"
	base 300x200 white draw [
		fill-pen yellow
		circle 150x100 70
	]
]
}
			task {Add `box 20x20 80x60` in the drawing. Then add `line 0x0 300x200`.}

		step "Pens"
			{`pen` is the color of the lines and `fill-pen` the color inside the shapes. They stay the same until
				you change them.}
			code {Red [Title: "Pens" Needs: View]

view/tight [
	title "Pens"
	base 300x200 white draw [
		line-width 5
		pen 200.140.20
		fill-pen 255.220.80
		circle 150x100 75
		pen off
		fill-pen 60.40.20
		circle 125x80 9
		circle 175x80 9
		fill-pen off
		pen 60.40.20
		arc 150x105 42x32 20 140
	]
]
}
			task {Make it sad: the last two numbers of `arc` are the start and the length of the smile, in degrees.}

		step "A drawing is a block"
			{A word with a colon marks a place in the drawing.}
			code {Red [Title: "Marks" Needs: View]

view/tight [
	title "Marks"
	base 300x200 white draw [
		pen off
		ball: fill-pen red circle 50x100 30
	]
]
}
			{Now `ball` is this part of the block: `fill-pen` is its first value, the center of the circle is the
				fourth one. Change them, and the picture follows.}
			try {ball/4: 200x100}
			try {ball/5: 60}
			try {ball/2: blue}

		step "Movement"
			{An animation changes the values of the drawing, many times per second.}
			code {Red [Title: "Movement" Needs: View]

speed: 3x2

view/tight [
	title "Movement"
	base 300x200 white rate 60 draw [
		pen off
		ball: fill-pen red circle 50x50 20
	] on-time [
		place: ball/4 + speed
		if place/x < 20  [speed/x: absolute speed/x]
		if place/x > 280 [speed/x: 0 - absolute speed/x]
		if place/y < 20  [speed/y: absolute speed/y]
		if place/y > 180 [speed/y: 0 - absolute speed/y]
		ball/4: place
	]
]
}
			{The script waits for the end of its window, but the console still works:}
			try {speed: 7x5}
			try {ball/5: 5}

		step "Turn and scale"
			{A transformation has its own block: it changes only what is inside. Blocks can be nested.}
			code {Red [Title: "Turn" Needs: View]

view/tight [
	title "Turn"
	base 300x300 white rate 60 draw [
		pen off
		wheel: rotate 0 150x150 [
			fill-pen 40.90.160
			box 60x60 240x240 20
			small: rotate 0 150x150 [
				fill-pen gold
				box 100x100 200x200 10
			]
		]
	] on-time [
		wheel/2: wheel/2 + 1
		small/2: small/2 - 3
	]
]
}
			task {Stop the big square, but not the small one.}

		step "Drawings made by code"
			{A drawing with a hundred shapes is not written by hand.}
			code {Red [Title: "Sunflower" Needs: View]

seeds: collect [
	keep [pen off translate 160x160]
	repeat i 400 [
		angle: i * 137.5
		far: 7 * square-root i
		place: as-point2D
			far * sine angle
			far * cosine angle
		color: as-color 255 255 - (to integer! i / 3) 40
		keep compose [fill-pen (color) circle (place) 4]
	]
]

view/tight [
	title "Sunflower"
	base 320x320 60.40.20 draw seeds
]
}
			task {Change 137.5 to 137, then to 90. A sunflower needs the right angle.}
	]

	lesson "Colors and light" "Gradients, glass and shadows" [
		step "From a color to another"
			{A pen can hold several colors. `linear` goes from the first one to the last one, between two points.}
			code {Red [Title: "Sunset" Needs: View]

view/tight [
	title "Sunset"
	base 400x260 draw [
		pen off
		fill-pen linear 40.40.110 200.80.110 255.190.90
			0x0 0x180
		box 0x0 400x180
		fill-pen 255.240.180
		circle 200x180 45
		fill-pen linear 90.50.100 20.30.70 0x180 0x260
		box 0x180 400x260
	]
]
}
			{The sea is drawn after the sun, so it hides one half of it.}
			task {Change the three colors of the sky for a sunny morning.}

		step "A ball"
			{`radial` starts from a point, and goes to the edge of a circle. After the colors come the center of
				this circle, its radius, and the place of the light. Move the mouse over the ball:}
			code {Red [Title: "A ball" Needs: View]

view/tight [
	title "A ball"
	base 300x240 white all-over draw [
		pen off
		light: fill-pen radial 255.220.220 red 100.0.10
			150x120 90 120x85
		circle 150x120 90
	] on-over [
		if 85 > distance? event/offset 150x120 [
			light/8: event/offset
		]
	]
]
}
			{Three colors are enough to make a circle look like a ball.}

		step "Colored glass"
			{A color can have a fourth number, its transparency: 0 is solid and 255 invisible. Where the glasses
				overlap, the colors mix.}
			code {Red [Title: "Glass" Needs: View]

view/tight [
	title "Glass"
	base 300x260 white draw [
		pen off
		fill-pen 255.0.0.100   circle 110x100 75
		fill-pen 0.170.0.100   circle 190x100 75
		fill-pen 0.80.255.100  circle 150x170 75
	]
]
}
			task {Draw four other circles with random places, by a loop.}

		step "Shadows"
			{`shadow` gives a shadow to all the shapes that follow it: how far, how soft, and its color. `shadow
				off` stops it.}
			code {Red [Title: "Shadows" Needs: View]

view/tight [
	title "Shadows"
	base 340x220 white draw [
		pen off
		shadow 6x8 16 0.0.0.140
		fill-pen gold
		box 40x40 180x160 14
		fill-pen crimson
		circle 215x130 50
		shadow off
		fill-pen white
		circle 215x130 20
	]
]
}

		step "A clear night"
			{A shadow without any distance is a glow. With it, and a loop for the stars, here is a landscape:}
			code {Red [Title: "Night" Needs: View]

stars: collect [
	loop 120 [
		keep reduce ['circle random 400x200 random 1.5]
	]
]

view/tight [
	title "Night"
	base 400x280 draw compose [
		pen off
		fill-pen linear 8.10.40 70.50.120 0x0 0x280
		box 0x0 400x280
		fill-pen 255.255.255.60
		(stars)
		shadow 0x0 50 255.250.200
		fill-pen 255.250.220
		circle 310x70 28
		shadow off
		fill-pen 30.30.70
		ellipse -80x190 360x200
		fill-pen 12.12.35
		ellipse 150x215 380x200
	]
]
}
			task {Replace the moon by a crescent: draw another circle over it, with the color of the sky.}
	]

	lesson "Curves and shapes" "Stars, waves, hearts and flowers" [
		step "From point to point"
			{`polygon` joins any number of points, and closes the shape. A loop calculates the ten points of a star:
				one far from the center, one near it.}
			code {Red [Title: "A star" Needs: View]

points: collect [
	repeat i 10 [
		far: pick [38 95] odd? i
		angle: i * 36
		keep as-point2D
			150 + (far * sine angle)
			125 - (far * cosine angle)
	]
]

view/tight [
	title "A star"
	base 300x240 white draw compose [
		pen 210.140.0
		line-width 5
		line-join round
		fill-pen gold
		polygon (points)
	]
]
}
			task {Make a star with seven branches: 14 points, and the angle becomes `i * 180 / 7`.}

		step "Curves"
			{A curve goes from its first point to its last one, and the points between them attract it. Move the mouse:}
			code {Red [Title: "Curves" Needs: View]

view/tight [
	title "Curves"
	base 360x240 white all-over draw [
		pen silver
		guide: line 40x200 180x40 320x200
		pen crimson
		line-width 6
		line-cap round
		wave: curve 40x200 180x40 320x200
	] on-over [
		guide/3: event/offset
		wave/3: event/offset
	]
]
}
			task {Give two points in the middle to the curve: `curve 40x200 100x20 260x380 320x200`.}

		step "Any shape"
			{`shape` is a small dialect in the dialect: a pen moves, then draws lines, curves and arcs, one after
				the other. The result is one shape, that can be filled.}
			code {Red [Title: "A heart" Needs: View]

view/tight [
	title "A heart"
	base 300x260 white draw [
		pen off
		shadow 4x6 14 0.0.0.120
		fill-pen linear 255.80.100 170.0.40 80x40 220x230
		shape [
			move 150x90
			curve 150x35 60x25 45x90
			curve 38x145 110x180 150x230
			curve 190x180 262x145 255x90
			curve 240x25 150x35 150x90
		]
	]
]
}

		step "Dashes"
			{`line-pattern` cuts a line in dashes: the length of a dash, then of a space. `line-width` is the unit.}
			code {Red [Title: "A road" Needs: View]

view/tight [
	title "A road"
	base 400x240 110.150.70 draw [
		fill-pen off
		pen 60.60.70
		line-width 64
		curve -20x220 130x-40 260x300 420x40
		pen white
		line-width 4
		line-pattern 6 5
		curve -20x220 130x-40 260x300 420x40
	]
]
}
			task {Use the rounded dots of `line-cap round` with `line-pattern 0 3`.}

		step "A flower"
			{Draw one petal well. Then a loop turns it around the center.}
			code {Red [Title: "A flower" Needs: View]

petals: collect [
	repeat i 12 [
		keep compose/deep [
			rotate (i * 30) 160x160 [
				ellipse 143x35 34x105
			]
		]
	]
]

view/tight [
	title "A flower"
	base 320x320 linen draw compose [
		pen 170.30.80
		fill-pen 255.100.150.90
		(petals)
		pen off
		fill-pen gold
		circle 160x160 26
	]
]
}
			task {Add a second row of petals, smaller and with another color.}
	]

	lesson "Move the paper" "Copy, flip, turn and cut a drawing" [
		step "The same thing elsewhere"
			{To draw a second house, do not change the house: move the paper. `translate` does it for the commands
				of its block.}
			code {Red [Title: "A street" Needs: View]

house: [
	fill-pen brick  box 0x40 80x110
	fill-pen brown  triangle -8x40 40x0 88x40
	fill-pen gold   box 48x56 66x74
	fill-pen maroon box 14x66 34x110
]

view/tight [
	title "A street"
	base 420x200 sky draw compose/only [
		pen off
		fill-pen leaf
		box 0x160 420x200
		translate 25x55 (house)
		translate 160x55 (house)
		translate 295x55 (house)
	]
]
}
			{After each block, the paper is back at its place. `compose/only` puts the whole block of the house in
				the drawing.}
			task {Add a small sun, and a tree between two houses.}

		step "Bigger, smaller, upside down"
			{`scale` multiplies the sizes, and a negative number flips the drawing. Here is a reflection in the water:}
			code {Red [Title: "Reflection" Needs: View]

tree: [
	fill-pen brown  box -5x-40 5x0
	fill-pen leaf   circle 0x-65 32
	fill-pen olive  circle 16x-52 20
]

view/tight [
	title "Reflection"
	base 360x260 draw compose/deep/only [
		pen off
		fill-pen sky
		box 0x0 360x140
		translate 80x140 (tree)
		translate 190x140 [scale 1.4 1.4 (tree)]
		translate 290x140 [scale 0.7 0.7 (tree)]
		fill-pen 60.110.170
		box 0x140 360x260
		translate 80x140 [scale 1.0 -0.8 (tree)]
		translate 190x140 [scale 1.4 -1.1 (tree)]
		translate 290x140 [scale 0.7 -0.6 (tree)]
		fill-pen 60.110.170.110
		box 0x140 360x260
	]
]
}
			{The first water is under the trees, the second one, transparent, is over them.}
			task {Add a tree of your own, and do not forget its reflection.}

		step "Turn and shrink"
			{A square, turned a little and made smaller, again and again:}
			code {Red [Title: "Whirl" Needs: View]

squares: collect [
	repeat i 40 [
		half: 160 - (i * 4) * 1x1
		keep compose/deep [
			pen (as-color 255 - (i * 5) i * 2 i * 5)
			rotate (i * 5) 180x180 [
				box (180x180 - half) (180x180 + half)
			]
		]
	]
]

view/tight [
	title "Whirl"
	base 360x360 black draw squares
]
}
			task {Change the angle from 5 to 3, then to 45.}

		step "Day and night"
			{`clip` draws only inside a rectangle. Here are two versions of the same place, and the mouse moves the
				border:}
			code {Red [Title: "Day and night" Needs: View]

scene: [
	pen off
	fill-pen sky   box 0x0 380x240
	fill-pen gold  circle 280x60 30
	fill-pen leaf  ellipse -60x150 500x200
]
night: [
	pen off
	fill-pen navy   box 0x0 380x240
	fill-pen white  circle 280x60 30
	fill-pen 0.40.0 ellipse -60x150 500x200
]

view/tight [
	title "Day and night"
	base 380x240 all-over draw compose/only [
		push (scene)
		curtain: clip 0x0 190x240 (night)
	] on-over [
		curtain/3: as-pair event/offset/x 240
	]
]
}
			task {Make it move from the top to the bottom.}

		step "Another dimension"
			{`matrix` can lean the paper. The same square, leaned in three ways, makes a cube:}
			code {Red [Title: "Cube" Needs: View]

letters: make font! [size: 48 color: white]

view/tight [
	title "Cube"
	base 320x300 linen draw [
		pen off
		font letters
		push [
			matrix [0.87 -0.5 0.87 0.5 60.0 95.0]
			fill-pen red
			box 0x0 110x110
			text 34x8 "R"
		]
		push [
			matrix [0.87 0.5 0.0 1.0 60.0 95.0]
			fill-pen crimson
			box 0x0 110x110
			text 34x8 "E"
		]
		push [
			matrix [0.87 -0.5 0.0 1.0 156.0 150.0]
			fill-pen brick
			box 0x0 110x110
			text 34x8 "D"
		]
	]
]
}
			{The six numbers say where the paper goes: its x axis, its y axis, and its corner. `push` protects the
				rest of the drawing from the changes.}
	]

	lesson "A clock in five steps" "From an empty circle to the time" [
		step "The face"
			{Let's build something real, one step at a time. First, two circles:}
			code {Red [Title: "Clock" Needs: View]

face-of-clock: [
	pen off
	shadow 3x5 14 0.0.0.150
	fill-pen 60.60.70
	circle 150x150 125
	shadow off
	fill-pen white
	circle 150x150 114
]

view/tight [
	title "Clock"
	base 300x300 linen draw face-of-clock
]
}

		step "The marks"
			{There are 60 marks, and one of five is longer. A loop writes them, with one rotation for each mark:}
			code {Red [Title: "Clock" Needs: View]

face-of-clock: [
	pen off
	shadow 3x5 14 0.0.0.150
	fill-pen 60.60.70
	circle 150x150 125
	shadow off
	fill-pen white
	circle 150x150 114
]
marks: collect [
	repeat i 60 [
		inner: pick [150x60 150x50] zero? i // 5
		keep compose/deep [
			rotate (i * 6) 150x150 [line 150x42 (inner)]
		]
	]
]

view/tight [
	title "Clock"
	base 300x300 linen draw compose [
		(face-of-clock)
		pen 60.60.70  line-width 2
		(marks)
	]
]
}
			task {Make the four main marks red.}

		step "The hands"
			{Each hand is a line that points to twelve, in its own rotation. The words with a colon give access to
				the angles:}
			code {Red [Title: "Clock" Needs: View]

face-of-clock: [
	pen off
	shadow 3x5 14 0.0.0.150
	fill-pen 60.60.70
	circle 150x150 125
	shadow off
	fill-pen white
	circle 150x150 114
]
marks: collect [
	repeat i 60 [
		inner: pick [150x60 150x50] zero? i // 5
		keep compose/deep [
			rotate (i * 6) 150x150 [line 150x42 (inner)]
		]
	]
]

view/tight [
	title "Clock"
	base 300x300 linen draw compose [
		(face-of-clock)
		pen 60.60.70  line-width 2
		(marks)
		line-cap round
		line-width 9
		hours: rotate 300 150x150 [line 150x155 150x90]
		line-width 5
		minutes: rotate 54 150x150 [line 150x155 150x60]
		line-width 2  pen red  fill-pen red
		seconds: rotate 180 150x150 [line 150x170 150x52]
		circle 150x150 5
	]
]
}
			try {hours/2: 90}
			try {minutes/2: 0}
			{It is three o'clock. The second value after each word is the angle, in degrees.}

		step "The time"
			{Five times per second, a timer reads the time and calculates the angles. The hour hand turns by 30
				degrees per hour, the other ones by 6 degrees per minute or per second.}
			code {Red [Title: "Clock" Needs: View]

face-of-clock: [
	pen off
	shadow 3x5 14 0.0.0.150
	fill-pen 60.60.70
	circle 150x150 125
	shadow off
	fill-pen white
	circle 150x150 114
]
marks: collect [
	repeat i 60 [
		inner: pick [150x60 150x50] zero? i // 5
		keep compose/deep [
			rotate (i * 6) 150x150 [line 150x42 (inner)]
		]
	]
]

set-hands: function ["Turns the hands" time [time!]][
	hours/2:   time/hour * 30 + (time/minute / 2.0)
	minutes/2: time/minute * 6 + (time/second / 10.0)
	seconds/2: time/second * 6
]

view/tight [
	title "Clock"
	base 300x300 linen rate 5 draw compose [
		(face-of-clock)
		pen 60.60.70  line-width 2
		(marks)
		line-cap round
		line-width 9
		hours: rotate 0 150x150 [line 150x155 150x90]
		line-width 5
		minutes: rotate 0 150x150 [line 150x155 150x60]
		line-width 2  pen red  fill-pen red
		seconds: rotate 0 150x150 [line 150x170 150x52]
		circle 150x150 5
	] on-time [
		set-hands now/time
	]
]
}
			{That is a working clock, in 45 lines.}

		step "Your turn"
			{Now it is yours. Here are some ideas:}
			{- With `now/time/precise` and `rate 60`, the red hand turns without any jump.}
			{- Add a text under the center: the date, or your name.}
			{- Choose other colors, for a clock that is easy to read at night.}
			{- Another city: `now/time + 6:00`. Add a `drop-list` with some cities.}
			{The example *Clock* of this site shows how far one can go with the same idea.}
	]

	lesson "Letters in a picture" "Fonts, titles and badges" [
		step "Choose a font"
			{`text` writes at a place, with the font that you have chosen before. A font is an object:}
			code {Red [Title: "Fonts" Needs: View]

title-font: make font! [
	name:  "Georgia"
	size:  40
	style: 'bold
	color: crimson
]
small-font: make font! [
	size:  12
	style: 'italic
	color: gray
]

view/tight [
	title "Fonts"
	base 360x180 white draw [
		font title-font
		text 40x40 "Red letters"
		font small-font
		text 44x110 "They are a part of the drawing"
	]
]
}
			try {title-font/size: 20}
			try {title-font/color: navy}

		step "In the middle"
			{`size-text` tells how much room a text needs. To center it, share the rest of the room in two:}
			code {Red [Title: "In the middle" Needs: View]

center-text: function [
	"Returns the place that puts a text in the middle"
	text  [string!]
	style [object!]
	size  [pair!]
][
	sample: make face! [type: 'text]
	sample/font: style
	size - (size-text/with sample text) / 2
]

heavy: make font! [size: 30 style: 'bold color: white]
label: "In the middle"

view/tight [
	title "In the middle"
	base 360x180 draw compose [
		pen off
		fill-pen linear crimson purple 0x0 360x180
		box 0x0 360x180
		font heavy
		text (center-text label heavy 360x180) (label)
	]
]
}
			task {Write another text, much longer or shorter.}

		step "Around a circle"
			{One rotation per letter, and the text goes around:}
			code {Red [Title: "Around" Needs: View]

message: "RED IS A SMALL LANGUAGE * WITH BIG DIALECTS * "
round-font: make font! [
	size:  14
	style: 'bold
	color: maroon
]
step: 360.0 / length? message

letters: collect [
	repeat i length? message [
		keep compose/deep [
			rotate (i * step) 160x160 [
				text 155x26 (form message/:i)
			]
		]
	]
]

view/tight [
	title "Around"
	base 320x320 linen rate 30 draw compose/deep [
		font round-font
		ring: rotate 0 160x160 [(letters)]
		pen off
		fill-pen crimson
		circle 160x160 60
	] on-time [
		ring/2: ring/2 + 0.5
	]
]
}
			task {Write your own message. The step adapts itself to its length.}

		step "A typewriter"
			{A drawing can show a string that changes. Here, a timer adds the letters one by one:}
			code {Red [Title: "Typewriter" Needs: View]

story: {Once upon a time,
there was a small language
that could draw, and count,
and open windows...}
typed: ""
mono: make font! [name: "Courier New" size: 14]

view/tight [
	title "Typewriter"
	base 360x180 ivory draw compose [
		font mono
		text 24x30 (typed)
	] rate 14 on-time [
		either tail? story [
			face/rate: none
		][
			append typed first story
			story: next story
		]
	]
]
}
			{The code never touches the drawing: the drawing has the same string as your program.}
	]

	lesson "Pictures made of pixels" "Images, pixel art and filters" [
		step "An image is a series"
			{An `image!` is a series of colors, with a size. You can read and change each pixel:}
			try {picture: make image! 100x100}
			try {picture/size}
			try {length? picture}
			try {picture/1}
			try {picture/1: red}
			try {picture/(5x2): blue}
			{A number counts the pixels from the first one, and a pair gives the column and the row.}

		step "Paint by calculation"
			{Two loops visit all the pixels. The color of each one comes from its place:}
			code {Red [Title: "Plasma" Needs: View]

wave: func [value [number!]][
	to integer! 127 + (127 * sine value)
]

picture: make image! 180x180
repeat y 180 [
	repeat x 180 [
		picture/(as-pair x y): as-color
			wave x * 4
			wave y * 3
			wave x + y * 2
	]
]

view/tight [
	title "Plasma"
	image 360x360 picture
]
}
			{That is 32,400 pixels.}
			task {Change the numbers after `*`, and try `x * y / 10` in one of the lines.}

		step "Pixel art"
			{A picture can be a text, with one letter per color. It is easy to read, and easy to change:}
			code {Red [Title: "Pixel art" Needs: View]

robot: [
	".....y......"
	".....k......"
	".gggggggggg."
	"rgbbgggggbbr"
	"rgbwggggbwgr"
	".gggggggggg."
	".ggkkkkkkgg."
	"...kwwwwk..."
	".rrrrrrrrrr."
	".r.ryryrr.r."
	".g.rrrrrr.g."
	"...k....k..."
	"..kk....kk.."
]
colors: #[
	#"y" 255.200.40   #"k" 60.60.75     #"g" 150.170.190
	#"b" 40.110.200   #"w" 255.255.255  #"r" 220.50.50
]

squares: collect [
	repeat y length? robot [
		repeat x length? robot/:y [
			if color: select colors robot/:y/:x [
				place: 24 * as-pair x y
				keep reduce [
					'fill-pen color 'box place place + 24
				]
			]
		]
	]
]

view/tight [
	title "Pixel art"
	base 336x360 linen draw compose [pen off (squares)]
]
}
			task {Draw something of your own: a cat, a ghost, a spaceship.}

		step "Draw once, use many times"
			{`draw` can also draw in an image. Then the image can fill other shapes, like a wallpaper:}
			code {Red [Title: "Wallpaper" Needs: View]

paper: draw 40x40 [
	pen off
	fill-pen 250.235.210
	box 0x0 40x40
	fill-pen crimson
	circle 20x20 9
	fill-pen gold
	circle 0x0 6  circle 40x0 6
	circle 0x40 6 circle 40x40 6
]

view/tight [
	title "Wallpaper"
	base 360x280 draw [
		pen off
		fill-pen bitmap paper
		box 0x0 360x280
		pen maroon
		line-width 4
		fill-pen white
		box 110x90 250x190 10
	]
]
}
			task {Draw another small image. Its borders must fit together.}

		step "A filter"
			{A filter reads each pixel and writes another one. This one turns a drawing to gray, when you press the
				button:}
			code {Red [Title: "Gray" Needs: View]

picture: draw 240x160 [
	pen off
	fill-pen linear 90.160.255 255.190.120 0x0 0x160
	box 0x0 240x160
	fill-pen 255.230.90
	circle 170x60 28
	fill-pen 30.140.70
	ellipse -40x100 340x140
]

turn-gray: function [picture [image!]][
	repeat i length? picture [
		color: picture/:i
		level: color/1 * 3 + (color/2 * 6) + color/3 / 10
		picture/:i: to tuple! reduce [level level level]
	]
]

view [
	title "Gray"
	below center
	image picture
	button "Turn it gray" [turn-gray picture]
]
}
			{The eye sees green better than red, and red better than blue. That is why the three colors do not count the
				same.}
			task {Write `invert-colors`: each part becomes 255 minus its value.}
	]

	lesson "Patterns made by rules" "Mazes, dots and spirals" [
		step "A maze"
			{In each square, a line goes up or down, by chance. That is all:}
			code {Red [Title: "Maze" Needs: View]

random/seed now/time/precise

lines: collect [
	repeat y 18 [
		repeat x 20 [
			place: 20 * as-pair x y
			keep 'line
			keep either random true [
				reduce [place - 20 place]
			][
				reduce [place - 20x0 place - 0x20]
			]
		]
	]
]

view/tight [
	title "Maze"
	base 400x360 48.40.90 draw compose [
		pen 170.160.255
		line-width 4
		line-cap round
		(lines)
	]
]
}
			{Run it again: each maze is a new one.}

		step "A triangle by chance"
			{Start anywhere. Choose one of the three corners by chance, go half of the way to it, and draw a dot. Do
				it 5000 times:}
			code {Red [Title: "Dots" Needs: View]

random/seed now/time/precise

corners: [(200, 10) (390, 340) (10, 340)]
place: (200, 200)

dots: collect [
	loop 5000 [
		place: place + (random/only corners) / 2
		keep reduce ['circle place 0.9]
	]
]

view/tight [
	title "Dots"
	base 400x350 white draw compose [
		pen off
		fill-pen crimson
		(dots)
	]
]
}
			{Nobody told it to draw triangles in the triangle. Simple rules can have surprising results.}
			task {Add the center of the triangle to the corners.}

		step "Wheels in wheels"
			{A pen turns around a point that turns around another one. Move the sliders to find your own figure:}
			code {Red [Title: "Wheels" Needs: View]

draw-wheels: does [
	speed: 2 + to integer! 10 * one/data
	small: 90 * two/data
	points: collect [
		repeat i 361 [
			turn: i * speed
			x: (75 * cosine i) + (small * cosine turn)
			y: (75 * sine i) + (small * sine turn)
			keep as-point2D 170 + x 140 + y
		]
	]
	append clear paper/draw compose [
		pen crimson line-width 2 line (points)
	]
]

view [
	title "Wheels"
	below
	paper: base 340x280 white draw []
	one: slider 340 40% [draw-wheels]
	two: slider 340 50% [draw-wheels]
	do [draw-wheels]
]
}
			{The speed is a whole number. This is why the line always comes back to its start.}

		step "Modern art"
			{Random places, random sizes, but a small choice of colors. Click on the picture to get another one:}
			code {Red [Title: "Modern art" Needs: View]

random/seed now/time/precise
colors: [
	230.57.70.60  241.196.15.60
	29.53.87.60   69.123.157.60
]

paint: does [
	collect [
		keep [pen off]
		loop 24 [
			keep reduce [
				'fill-pen random/only colors
				'circle random 380x300 10 + random 70
			]
		]
	]
]

view/tight [
	title "Modern art"
	base 380x300 245.240.230 draw paint [
		face/draw: paint
	]
]
}
			task {Use squares, or lines with different widths.}
	]

	lesson "Movement that feels real" "Gravity, springs and fireworks" [
		step "Gravity"
			{At each moment, the speed changes the place, and the gravity changes the speed. On the ground, the ball
				leaves again a little slower.}
			code {Red [Title: "Gravity" Needs: View]

place: (60, 40)
speed: (2, 0)
gravity: (0, 0.4)

view/tight [
	title "Gravity"
	base 400x260 white rate 60 draw [
		pen off
		fill-pen silver
		box 0x240 400x260
		fill-pen crimson
		ball: circle 60x40 18
	] on-time [
		speed: speed + gravity
		place: place + speed
		if place/y > 222 [
			place/y: 222
			speed/y: -0.85 * speed/y
		]
		if any [place/x < 18  place/x > 382][
			speed/x: 0 - speed/x
		]
		ball/2: place
	]
]
}
			{Play with it from the console:}
			try {speed: (4, -12)}
			{And on a much bigger planet:}
			try {gravity: (0, 2)}

		step "Slow down gently"
			{At each moment, go one tenth of the way that is left. The movement starts fast and ends softly. Click
				somewhere:}
			code {Red [Title: "Gently" Needs: View]

place: target: (200, 130)

view/tight [
	title "Gently"
	base 400x260 white rate 60 draw [
		pen off
		fill-pen 40.110.220
		ball: circle 200x130 16
	] on-down [
		target: event/offset
	] on-time [
		place: target - place / 10 + place
		ball/2: place
	]
]
}
			task {Go one third of the way, then one thirtieth.}

		step "A spring"
			{A spring pulls harder when it is longer, and never stops exactly at its place: it goes too far, and comes
				back. Click somewhere:}
			code {Red [Title: "Spring" Needs: View]

place: (200, 180)
target: (200, 130)
speed: (0, 0)

view/tight [
	title "Spring"
	base 400x260 white rate 60 draw [
		pen silver
		line-width 3
		spring: line 200x130 200x180
		pen off
		fill-pen 0.150.90
		ball: circle 200x180 20
	] on-down [
		spring/2: target: event/offset
	] on-time [
		speed: target - place * 0.06 + speed * 0.94
		place: place + speed
		spring/3: ball/2: place
	]
]
}
			{0.06 is the strength of the spring, and 0.94 what is left of the speed after each moment. The console
				can change the place:}
			try {place: (20, 20)}

		step "Fireworks"
			{A hundred sparks are not more difficult than one: each one has its place and its speed, in a block.
				Click in the sky:}
			code {Red [Title: "Fireworks" Needs: View]

random/seed now/time/precise
sparks: make block! 300
colors: [255.200.60 255.90.90 120.220.255 180.255.140]

explode: function ["Adds sparks" place [point2D!]][
	color: random/only colors
	loop 60 [
		angle: random 360.0
		force: random 4.5
		append night/draw reduce [
			'fill-pen color 'circle place 3.5
		]
		append sparks as-point2D
			force * cosine angle
			force * sine angle
	]
]

move-sparks: function ["Moves and shrinks each spark"][
	shape: skip night/draw 2
	forall sparks [
		sparks/1: sparks/1 * 0.98 + (0, 0.05)
		shape/4: shape/4 + sparks/1
		shape/5: max 0.0 shape/5 - 0.04
		shape: skip shape 5
	]
	if shape/-1 = 0.0 [
		clear skip night/draw 2
		clear sparks
	]
]

view/tight [
	title "Fireworks"
	night: base 420x300 10.10.35 rate 60 draw [pen off]
		on-down [explode event/offset]
		on-time [move-sparks]
	do [explode (210, 110)]
]
}
			task {Add colors, more sparks, or a little wind.}
	]

	lesson "Vector balls" "The classic of the old demos, in five steps" [
		step "One ball"
			{At the end of the 1980s, the demos of the home computers showed objects made of shiny balls, turning in
				space: the _vector balls_, or _vector bobs_. A ball was a small image, because calculating its light at
				each moment was too slow. We do the same: `draw` makes the image, only once.}
			code {Red [Title: "One ball" Needs: View]

ball: draw/transparent 64x64 [
	pen off
	fill-pen radial 255.225.225 235.25.45 75.0.20
		32x32 31 23x19
	circle 32x32 31
]

view/tight [
	title "One ball"
	base 440x280 black draw [
		image ball 40x30  240x230
		image ball 220x50 340x170
		image ball 320x70 390x140
	]
]
}
			{After an image, two points say where it goes: it is stretched between them. A smaller ball looks farther.}

		step "A place in space"
			{In space, a place has three numbers: from left to right, from top to bottom, and from far to near. This
				is a value too, a `point3D!`.}
			code {Red [Title: "In space" Needs: View]

ball: draw/transparent 64x64 [
	pen off
	fill-pen radial 255.225.225 235.25.45 75.0.20
		32x32 31 23x19
	circle 32x32 31
]

places: collect [
	foreach z [-1 0 1][
		foreach y [-1 0 1][
			foreach x [-1 0 1][keep as-point3D x y z]
		]
	]
]

scene: collect [
	foreach place places [
		zoom: 300 / (4.2 - place/z)
		center: as-point2D
			220 + (place/x * zoom)
			160 + (place/y * zoom)
		half: 0.2 * zoom * 1x1
		keep reduce [
			'image ball center - half center + half
		]
	]
]

view/tight [
	title "In space"
	base 440x320 black draw scene
]
}
			{The whole secret of 3D is the line of `zoom`: divide by the distance. 4.2 is the place of your eye.}
			try {places/1}
			try {places/1 * 2 + (0, 0, 5)}
			task {Come closer with 2.8, then go away with 12.}

		step "Make it turn"
			{Turning around a vertical axis changes two of the three numbers, with a sine and a cosine. Then the far
				balls must be drawn first. Points are compared by their first number: put the distance there, and `sort`
				does the work.}
			code {Red [Title: "Turning" Needs: View]

ball: draw/transparent 64x64 [
	pen off
	fill-pen radial 255.225.225 235.25.45 75.0.20
		32x32 31 23x19
	circle 32x32 31
]

places: collect [
	foreach x [-1 -0.33 0.33 1][
		foreach y [-1 -0.33 0.33 1][
			foreach z [-1 -0.33 0.33 1][
				keep as-point3D x y z
			]
		]
	]
]
scene: collect [
	loop length? places [
		keep reduce ['image ball (0, 0) (0, 0)]
	]
]
angle: 0
turned: make block! length? places

place-balls: function ["Updates the drawing"][
	cos-a: cosine angle
	sin-a: sine angle
	clear turned
	foreach place places [
		x: place/x * cos-a + (place/z * sin-a)
		z: place/z * cos-a - (place/x * sin-a)
		append turned as-point3D z x place/y
	]
	images: scene
	foreach spot sort turned [
		zoom: 300 / (4.2 - spot/x)
		center: as-point2D
			220 + (spot/y * zoom)
			160 + (spot/z * zoom)
		half: 0.17 * zoom * 1x1
		images/3: center - half
		images/4: center + half
		images: skip images 4
	]
]

view/tight/no-sync [
	title "Turning"
	base 440x320 black rate 60 draw scene on-time [
		angle: angle + 1.5
		place-balls
		show face
	]
]
}
			{With `no-sync`, the window does not follow each change of the drawing. It waits for `show`, once per
				image.}
			task {Take `sort` away, and see why it is there.}

		step "Another shape"
			{A shape is only a list of places. To go from a shape to another, each ball goes one tenth of its way at
				each moment, as in the lesson about movement. Click on the picture:}
			code {Red [Title: "Shapes" Needs: View]

ball: draw/transparent 64x64 [
	pen off
	fill-pen radial 255.225.225 235.25.45 75.0.20
		32x32 31 23x19
	circle 32x32 31
]

cube: collect [
	foreach x [-1 -0.33 0.33 1][
		foreach y [-1 -0.33 0.33 1][
			foreach z [-1 -0.33 0.33 1][
				keep as-point3D x y z
			]
		]
	]
]
sphere: collect [
	repeat i 64 [
		y: i - 0.5 / 32 - 1
		far: square-root 1 - (y * y)
		turn: i * 137.5
		keep 1.3 * as-point3D
			far * cosine turn
			y
			far * sine turn
	]
]
shapes: reduce [sphere cube]
places: copy cube

scene: collect [
	loop 64 [keep reduce ['image ball (0, 0) (0, 0)]]
]
angle: 0
turned: make block! 64

place-balls: function ["Updates the drawing"][
	cos-a: cosine angle
	sin-a: sine angle
	clear turned
	repeat i 64 [
		way: shapes/1/:i - places/:i
		places/:i: places/:i + (way / 10)
		place: places/:i
		x: place/x * cos-a + (place/z * sin-a)
		z: place/z * cos-a - (place/x * sin-a)
		append turned as-point3D z x place/y
	]
	images: scene
	foreach spot sort turned [
		zoom: 300 / (4.2 - spot/x)
		center: as-point2D
			220 + (spot/y * zoom)
			160 + (spot/z * zoom)
		half: 0.17 * zoom * 1x1
		images/3: center - half
		images/4: center + half
		images: skip images 4
	]
]

view/tight/no-sync [
	title "Shapes"
	base 440x320 black rate 60 draw scene on-time [
		angle: angle + 1.5
		place-balls
		show face
	] on-down [
		reverse shapes
	]
]
}
			{Three points and one division move a ball in space: the calculation is the same as with numbers.}
			task {Add a third shape: 64 balls in a flat circle. Replace `reverse shapes` with `move shapes tail
				shapes`.}

		step "The show"
			{Now everything together: five shapes with 125 balls, twelve levels of light, a floor like a mirror, and the
				letters in a wave that no demo could go without.}
			code {Red [Title: "Vector balls" Needs: View]

count: 125

; The same ball, from dark to bright

balls: collect [
	repeat i 12 [
		light: i / 15.0 + 0.2
		keep draw/transparent 64x64 compose [
			pen off
			fill-pen radial
				(255.225.225 * light)
				(235.25.45 * light)
				(75.0.20 * light)
				32x32 31 23x19
			circle 32x32 31
		]
	]
]

; The shapes: 125 places for each one

sphere: collect [
	repeat i count [
		y: i - 0.5 / count * 2 - 1
		far: square-root 1 - (y * y)
		turn: i * 137.5
		keep 1.2 * as-point3D
			far * cosine turn
			y
			far * sine turn
	]
]
pixels: [
	"XXX..XXXX.XXX."
	"X..X.X....X..X"
	"XXX..XXX..X..X"
	"X.X..X....X..X"
	"X..X.XXXX.XXX."
]
word: collect [
	foreach z [-1 0 1][
		repeat y 5 [
			repeat x 14 [
				if pixels/:y/:x = #"X" [
					place: as-point3D x y z
					keep place - (7.5, 3.5, 0) / 4
				]
			]
		]
	]
	repeat x 14 [
		place: as-point3D x 6.5 0
		keep place - (7.5, 3.5, 0) / 4
	]
]
ring: collect [
	repeat i count [
		turn: i * 360.0 / count
		roll: i * 60
		far: 1.1 + (0.4 * cosine roll)
		keep as-point3D
			far * cosine turn
			0.4 * sine roll
			far * sine turn
	]
]
spiral: collect [
	repeat i count [
		side: pick [0.75 -0.75] odd? i
		keep as-point3D
			side * cosine i * 8
			i - 63 / 50.0
			side * sine i * 8
	]
]
cube: collect [
	repeat x 5 [
		repeat y 5 [
			repeat z 5 [
				place: as-point3D x y z
				keep place - (3, 3, 3) * 0.42
			]
		]
	]
]

shapes: reduce [word sphere cube ring spiral]
places: copy last shapes
turned: make block! count
ticks: 0

; Two drawings: the balls, and the letters

scene: collect [
	loop count [
		keep reduce ['image balls/1 (0, 0) (0, 0)]
	]
]
letters: collect [
	loop 34 [keep reduce ['text (0, 0) copy " "]]
]
message: rejoin [
	"          VECTOR BALLS, THE CLASSIC OF THE OLD "
	"DEMOS, NOW IN RED * EACH BALL IS AN IMAGE, "
	"DRAWN ONCE * THE FLOOR SHOWS THE SAME DRAWING, "
	"UPSIDE DOWN * "
]
wave-font: make font! [
	name:  "Courier New"
	size:  18
	style: 'bold
	color: 255.220.120
]

place-balls: function ["Moves, turns and sorts them"][
	step: ticks // 240
	if step = 0 [move shapes tail shapes]
	angle: ticks * 1.5 + 180
	cos-a: cosine angle
	sin-a: sine angle
	cos-b: cosine 25 * sine ticks
	sin-b: sine 25 * sine ticks
	clear turned
	repeat i count [
		if step * 2 > i [
			way: shapes/1/:i - places/:i
			places/:i: places/:i + (way / 10)
		]
		place: places/:i
		x: place/x * cos-a + (place/z * sin-a)
		z: place/z * cos-a - (place/x * sin-a)
		append turned as-point3D
			z * cos-b + (place/y * sin-b)
			x
			place/y * cos-b - (z * sin-b)
	]
	images: scene
	foreach spot sort turned [
		zoom: 320 / (4.2 - spot/x)
		center: as-point2D
			220 + (spot/y * zoom)
			130 + (spot/z * zoom)
		half: 0.17 * zoom * 1x1
		light: to integer! spot/x + 1.4 * 4.4
		images/2: pick balls max 1 min 12 light
		images/3: center - half
		images/4: center + half
		images: skip images 4
	]
]

place-letters: function ["Moves the wave to the left"][
	slide: ticks * 2 // 14
	if slide = 0 [append message take message]
	letter: letters
	repeat i 34 [
		x: i - 1 * 14 - slide
		y: 10 * sine ticks * 4 + x
		letter/2: as-point2D x 295 + y
		letter/3/1: message/:i
		letter: skip letter 3
	]
]

view/tight/no-sync [
	title "Vector balls"
	base 440x340 rate 60 draw compose/deep/only [
		pen off
		fill-pen linear 12.8.40 60.20.90 0x0 0x250
		box 0x0 440x250
		push (scene)
		fill-pen linear 30.12.60 8.4.24 0x250 0x340
		box 0x250 440x340
		clip 0x250 440x340 [
			translate 0x500 [scale 1.0 -1.0 (scene)]
			fill-pen linear 30.12.60.110 8.4.24.20
				0x250 0x340
			box 0x250 440x340
		]
		font wave-font
		push (letters)
	] on-time [
		ticks: ticks + 1
		place-balls
		place-letters
		show face
	]
]
}
			{The mirror is one line of code: the block of the balls is twice in the drawing, and the second time it
				is upside down. When a ball moves, both follow.}
			task {Add a sixth shape to the block `shapes`, and write your own message.}
	]
]
