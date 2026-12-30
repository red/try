Red [
	Title: "The tour, chapter: Languages of your own"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter dialects "Languages of your own" "Parse, and small languages"

	lesson "Parse" "Understand texts, without regular expressions" [
		step "Describe the text"
			{`parse` compares a text with a rule. The rule is a block, in a dialect that you can almost read aloud.}
			try {parse "aaabb" [some "a" some "b"]}
			try {parse "aaabc" [some "a" some "b"]}
			{`some` means one or more, `any` means zero or more, `opt` means zero or one. A bar separates choices:}
			try {parse "red pen" [
	["red" | "blue"] " " ["pen" | "ball"]
]}

		step "Take pieces"
			{`to` goes just before something, `thru` goes just after it. `copy` keeps the part of the text that a
				rule has read.}
			try {parse "name: Nina" [
	copy key to ":"
	thru " "
	copy value to end
]}
			try {print [key "is" value]}
			{`collect` and `keep` make a list of the pieces:}
			try {parse "<b>Red</b> and <b>Draw</b>" [
	collect any [thru "<b>" keep to "</b>"]
]}

		step "Rules have names"
			{A rule is a block, so a word can hold it. Large grammars stay easy to read.}
			code {Red [Title: "Phone numbers"]

digit: charset "0123456789"
phone: [3 digit "-" 4 digit]

letter: "Call 555-1234, or 555-9876 in the evening."

phones: parse letter [
	collect any [keep phone | skip]
]

foreach number phones [print ["Found:" number]]
}
			task {Add `555 4321` to the letter, and accept a space instead of the dash: `["-" | " "]`.}

		step "Rules that act"
			{Code in parentheses is evaluated when the rule gets there.}
			code {Red [Title: "Count the fruits"]

digit: charset "0123456789"
total: 0

parse "3 apples, 12 pears and 5 plums" [
	any [
		copy number some digit
		(total: total + to integer! number)
		| skip
	]
]

print [total "fruits"]
}
			task {Print each number when it is found.}

		step "Rules that use themselves"
			{Most regular expressions cannot check nested parentheses. A rule can, since it can contain its own name.}
			code {Red [Title: "Nested"]

nested: [any ["(" nested ")"]]

print parse "(()(()))" nested
print parse "(()" nested
}
			{With a few more rules, you have the grammar of a calculator:}
			try {digit: charset "0123456789"
sign: charset "+-*/"
value: [some digit | "(" formula ")"]
formula: [value any [sign value]]}
			try {parse "12+(3*(4-1))" formula}
			try {parse "12+(3*(4-1)" formula}

		step "Blocks too"
			{`parse` also reads blocks. It then compares words, values and types, instead of characters.}
			code {Red [Title: "Read a block"]

team: [
	Nina 32 years
	Bob 45 years
	Zoe 28 years
]

parse team [
	any [
		set name word! set age integer! 'years
		(print [name "was born around" now/year - age])
	]
]
}
			{This is exactly what you need to read a language of your own: see the lesson *Your own dialect*.}
	]

	lesson "Change while reading" "Replace, clean, translate, hide" [
		step "Cats and dogs"
			{`parse` does more than read. With `change`, `insert` and `remove`, a rule modifies the text at the
				place that it has reached:}
			try {pets: "Cats chase cats"}
			try {parse pets [to "cats" change "cats" "dogs"]}
			try {pets}
			{Only the first one has changed: the rule stopped there, and `false` says that it did not reach the end.
				This loop goes through the whole text: change something, or else go one character further with `skip`.}
			try {parse pets [
	any [change "cats" "birds" | skip]
]}
			try {pets}
			{Capital letters make no difference, unless you write `parse/case`.}

		step "Clean a page"
			{This text comes from a web page, with its tags and too many spaces. Two passes, and it is readable:}
			code {Red [Title: "Cleaner"]

page: {<h1>Soup   of  the day</h1>
<p>Carrots,    <b>ginger</b>   and a bit
of    <i>orange</i>.</p>}

tag: ["<" thru ">"]

parse page [any [remove tag | skip]]
parse page [any [change some " " " " | skip]]

print page
}
			{In the second rule, `some " "` is what to find, and the next space is what to put there.}
			task {Put everything on one line: change each `newline` to a space, before the second pass.}

		step "Smile"
			{With a bar between them, the rule tries several changes at each place:}
			code {Red [Title: "Smile"]

message: "Hello :) I am late :( See you <3"

parse message [
	any [
		  change ":)" "🙂"
		| change ":(" "🙁"
		| change "<3" "❤"
		| skip
	]
]

print message
}
			task {Add `:D`, `;)` and `(y)`.}

		step "Speak like a pirate"
			{What to put there can be calculated: write the code in parentheses. Here, each word is searched for in a
				dictionary, and it stays the same when it is not found.}
			code {Red [Title: "Pirate" Needs: View]

pirate: #[
	"hello" "ahoy"		"friend"  "matey"
	"my"	"me"		"friends" "mateys"
	"is"	"be"		"are"	  "be"
	"you"	"ye"		"the"	  "th'"
	"yes"	"aye"		"of"	  "o'"
	"money"	"treasure"	"car"	  "ship"
	"house"	"cabin"		"wine"	  "rum"
]
letter: charset [#"a" - #"z" #"A" - #"Z"]

translate: function [
	text [string!]
	return: [string!]
	/local word
][
	text: copy text
	parse text [
		any [
			change copy word some letter (
				any [select pirate word word]
			)
			| skip
		]
	]
	text
]

view [
	title "Speak like a pirate"
	below
	story: area 380x90 wrap {Hello my friends!
The money is in the car, and the wine
is in the house. Are you coming?} on-change [
		result/text: translate face/text
	]
	result: text 380x90 font-size 12 font-color 160.90.20
	do [result/text: translate story/text]
]
}
			task {Teach it ten more words. Any language is welcome.}

		step "A secret message"
			{A letter is a value too, and you can add a number to it. Here each letter is replaced by the one that is 13
				places further. 13 is half of 26, so the same function writes the message and reads it:}
			code {Red [Title: "Secret"]

letter: charset [#"a" - #"z"]

hide: function [text [string!] /local c][
	parse text [
		any [
			change set c letter (
				#"a" + (c - #"a" + 13 // 26)
			)
			| skip
		]
	]
	text
]
}
			try {secret: hide "meet me at noon"}
			try {hide secret}
			task {Give the number of places to the function. Which number reads what 5 has written?}
	]

	lesson "Read a data file" "From lines of text to a chart" [
		step "One line"
			{Weather stations, shops and banks give their data in files like this one: one line for each day, with
				separators. A rule describes a line, and it checks each piece.}
			code {Red [Title: "One line"]

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]

record: [
	4 digit "-" 2 digit "-" 2 digit ";"
	some [letter | " "] ";"
	opt "-" some digit ";"
	some letter
]

print parse "2026-01-14;New York;-6;snow" record
print parse "2026-01-14;New York;cold;snow" record
}
			{`4 digit` means exactly four. The second line is refused: `cold` is not a number.}

		step "Keep the values"
			{Put a `copy` in front of each piece. They are still texts, and `load` makes real values of them.}
			code {Red [Title: "Values"]

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]

record: [
	copy day	 [4 digit "-" 2 digit "-" 2 digit] ";"
	copy town	 some [letter | " "] ";"
	copy degrees [opt "-" some digit] ";"
	copy weather some letter
]

parse "2026-01-14;New York;-6;snow" record
print [town "had" weather "on" day]
}
			try {day}
			try {load day}
			try {(load day) + 30}
			try {2 * load degrees}

		step "All the lines"
			{A file is some records, with a new line after each one. `keep` can take the result of some code:}
			code {Red [Title: "Table"]

file: {2026-01-14;New York;-6;snow
2026-01-14;Lisbon;14;sun
2026-01-14;Oslo;-11;snow
2026-01-14;Paris;5;rain}

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]

record: [
	copy day	 [4 digit "-" 2 digit "-" 2 digit] ";"
	copy town	 some [letter | " "] ";"
	copy degrees [opt "-" some digit] ";"
	copy weather some letter
]

table: parse file [
	collect some [
		record
		keep (reduce [load degrees town])
		[newline | end]
	]
]

foreach row sort table [print row]
}
			{Four rules and one loop, and the towns are sorted from the coldest to the warmest.}
			try {first table}
			try {last table}
			task {Keep only the towns with snow: `if (weather = "snow")` in the rule, or else skip the line.}

		step "Where is the mistake?"
			{Real files have mistakes. A good program says where. Count the lines, and note where each one starts:}
			code {Red [Title: "Where?"]

file: {2026-01-14;New York;-6;snow
2026-01-14;Lisbon;14;sun
2026-01-14;Oslo;minus 11;snow
2026-01-14;Paris;5;rain}

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]

record: [
	4 digit "-" 2 digit "-" 2 digit ";"
	some [letter | " "] ";"
	opt "-" some digit ";"
	some letter
]

line: 1
good?: parse file [
	some [
		start: record
		[newline (line: line + 1) | end]
	]
]

unless good? [
	print ["Line" line "is wrong:"]
	print copy/part start find start newline
]
}
			task {Correct the line in the file, and run it again.}

		step "The chart"
			{The values are numbers now, so drawing them is easy. Red above zero, blue below:}
			code {Red [Title: "Chart" Needs: View]

file: {Mon;-6
Tue;-3
Wed;2
Thu;7
Fri;9
Sat;4
Sun;-2}

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]

place: 30x130
bars: copy [pen off]

draw-bar: function [name [string!] degrees [integer!]][
	color: either degrees < 0 [70.130.220][230.80.60]
	repend bars [
		'fill-pen color
		'box place - 0x2 place + as-pair 36 degrees * -11
	]
	repend bars ['text place + 5x82 name]
	set 'place place + 54x0
]

parse file [
	some [
		copy name some letter ";"
		copy degrees [opt "-" some digit]
		[newline | end]
		(draw-bar name load degrees)
	]
]

view/tight [
	title "Temperatures"
	base 420x240 white draw bars
]
}
			task {Write each temperature near its bar: another `text` in the function.}
	]

	lesson "A notepad that calculates" "A grammar, a pile and a window" [
		step "The grammar"
			{Three short rules describe any calculation. A formula is made of products, a product is made of values, and
				a value is a number, or a formula in parentheses.}
			code {Red [Title: "Grammar"]

digit:	 charset "0123456789"
number:	 [some digit opt ["." some digit]]
value:	 [number | "(" formula ")"]
product: [value any [["*" | "/"] value]]
formula: [product any [["+" | "-"] product]]

foreach text ["2+3*4" "(2+3)*4" "2+*4" "((1))"][
	print [text "->" parse text formula]
]
}
			{The rules answer a first question: is this a calculation? Next, the result.}

		step "A pile of numbers"
			{To calculate, put each number on a pile. An operation takes the last two, and puts its result there.
				Here is
				`2 + 3 * 4`, by hand:}
			code {Red [Title: "Pile"]

pile: []

calculate: function [operation [word!]][
	b: take/last pile
	a: take/last pile
	append pile do reduce [a operation b]
]
}
			try {append pile [2 3 4]}
			try {calculate '*}
			try {calculate '+}
			{The operation is a word, `'*` or `'+`. `reduce` makes the block `[3 * 4]`, and `do` evaluates it.}

		step "The rules calculate"
			{Put these actions in the grammar, in parentheses:}
			code {Red [Title: "Calculate"]

digit: charset "0123456789"
pile:  []

calculate: function [operation [word!]][
	b: take/last pile
	a: take/last pile
	append pile do reduce [a operation b]
]

number: [
	copy digits [some digit opt ["." some digit]]
	(append pile load digits)
]
value:	 [number | "(" formula ")"]
product: [
	value any [
		  "*" value (calculate '*)
		| "/" value (calculate '/)
	]
]
formula: [
	product any [
		  "+" product (calculate '+)
		| "-" product (calculate '-)
	]
]

evaluate: function [text [string!]][
	clear pile
	if parse text formula [first pile]
]
}
			try {evaluate "2+3*4"}
			try {evaluate "(2+3)*4"}
			try {2 + 3 * 4}
			{Red goes from left to right, and your language follows the rule of mathematics. A dialect has its own
				rules, and you choose them.}
			task {Accept `%`: `"50%"` is 0.5. After `digits`, look for `opt ["%" (…)]`.}

		step "Lines with names"
			{Now the notepad. `price = 12.5` gives a name to a result, and the next lines use it. Change a number, and
				everything below follows:}
			code {Red [Title: "Notepad" Needs: View]

digit:	charset "0123456789"
letter:	charset [#"a" - #"z" #"A" - #"Z"]
pile:	[]
names:	#[]

calculate: function [operation [word!]][
	b: take/last pile
	a: take/last pile
	append pile do reduce [a operation b]
]

number: [
	copy digits [some digit opt ["." some digit]]
	(append pile load digits)
]
name: [copy word some letter]
value: [
	number
	| "(" formula ")"
	| name (append pile any [select names word 0])
]
product: [
	value any [
		  "*" value (calculate '*)
		| "/" value (calculate '/)
	]
]
formula: [
	product any [
		  "+" product (calculate '+)
		| "-" product (calculate '-)
	]
]

evaluate: function [text [string!] /local target][
	clear pile
	text: trim/all copy text
	case [
		empty? text [""]
		parse text [name "=" (target: word) formula][
			put names target first pile
		]
		parse text formula [first pile]
	]
]

calculate-page: function [][
	clear names
	results/text: rejoin collect [
		foreach line split page/text newline [
			keep any [attempt [evaluate line] "?"]
			keep newline
		]
	]
]

view [
	title "Notepad"
	page: area 250x200 font-size 12 {price = 12.5
number = 3

price * number
(price + 2) * number

total = price * number
total * 1.2} on-change [calculate-page]
	results: text 100x200 font-size 12 font-color crimson
	do [calculate-page]
]
}
			{Type `1/0`: `attempt` gives `none` in place of the error, and `any` takes the next value, `?`.}
			{Some programs sell this idea. Yours has seventy lines, and you know every one of them.}
			task {Print the last results in the title of the window, or accept names with digits, such as `price2`.}
	]

	lesson "Rules for blocks" "Types, options, blocks in blocks" [
		step "Types and words"
			{In a block, a rule can name a type. A word must be there as it is when you quote it. For the other
				values, use `quote`.}
			try {parse [Nina 32 nina@home.org][
	word! integer! email!
]}
			try {parse [32 Nina][word! integer!]}
			try {parse [add 5 to 10][
	'add integer! 'to integer!
]}
			try {parse [1 1 1][some quote 1]}
			{There are also families of types: `number!` accepts `5`, `5.0` and `5%`.}

		step "In any order"
			{Nobody remembers the order of the options. When each option has its own type, the order is free: a text
				is the message, a pair is the size, a word is the color.}
			code {Red [Title: "Notes" Needs: View]

notes: [
	note "Buy some bread" yellow
	note sky 150x90 "Call Nina"
	note "Sleep" 90x90
]

layout-code: [title "Notes" backdrop beige]

note: [
	'note (size: 120x120 color: 'white message: "")
	any [
		  set message string!
		| set size pair!
		| ahead word! not 'note set color word!
	]
	(append layout-code compose [
		base (size) (get color) (message)
	])
]

if parse notes [some note][view layout-code]
}
			{The first line of the rule gives the default values. You know a dialect that works in this way: in VID,
				`button red "OK" 80x30` and `button 80x30 "OK" red` are the same button.}
			task {Accept an integer, for the size of the letters: `font-size (letters)`.}

		step "Blocks in blocks"
			{`into` goes inside a block with a rule. When the rule contains its own name, it follows a tree to the
				end of each branch:}
			code {Red [Title: "Family"]

family: [
	Rose [
		Paul [Nina [] Bob []]
		Marie [Zoe [Tom []] Ali []]
	]
]

indent: ""
total: 0

person: [
	set name word! (
		print [indent name]
		total: total + 1
	)
	into [
		(append indent "    ")
		any person
		(clear skip tail indent -4)
	]
]

parse family person
print [total "persons"]
}
			task {Count only the persons without children: `into [end (…)]`.}

		step "Read a program"
			{Your programs are blocks too. So a rule can read them, and this one finds each word that receives a value.
				`ahead` looks at the next value without passing it, and `into` enters the block:}
			code {Red [Title: "Find words"]

program: [
	price: 12
	if price > 10 [
		rebate: 2
		foreach day days [total: price - rebate]
	]
]

set-words: [
	any [
		  keep set-word!
		| ahead block! into set-words
		| skip
	]
]

probe parse program [collect set-words]
}
			{Now give it the script that you are reading:}
			try {program: load %lesson.red}
			try {parse program [collect set-words]}
			{Tools that check, count or transform programs begin like this. In Red, they are a few lines long.}
	]

	lesson "Your own dialect" "A small language to draw scenes" [
		step "Start with the end"
			{A dialect starts with a wish: what would you like to write? For example, this:}
			code {Red [Title: "Scene"]

scene: [
	a sun at 330x60
	a house at 200x200
	a tree at 70x210
]

print length? scene
}
			{Run it: there is no error. This text is already a valid block of twelve values, words and positions.
				Red did half of the work.}

		step "Read it"
			{Now describe a sentence of this language, for `parse`:}
			code {Red [Title: "Scene"]

scene: [
	a sun at 330x60
	a house at 200x200
	a tree at 70x210
]

sentence: [
	'a set thing word! 'at set place pair!
	(print ["I see a" thing "at" place])
]

print parse scene [some sentence]
}
			{A quoted word, such as `'at`, must be there as it is. `word!` accepts any word, and `pair!` any position.}

		step "Do something with it"
			{Each thing has a small drawing around the position `0x0`. A sentence adds its drawing at the right place.}
			code {Red [Title: "Scene" Needs: View]

scene: [
	a sun at 330x60
	a house at 200x200
	a tree at 70x210
]

models: [
	sun	  [fill-pen gold circle 0x0 32]
	house [
		fill-pen wheat box -45x-50 45x40
		fill-pen brick polygon -58x-50 0x-98 58x-50
		fill-pen brown box -12x0 12x40
	]
	tree  [
		fill-pen brown box -6x-10 6x40
		fill-pen leaf circle 0x-30 32
	]
]

drawing: copy [pen off]

sentence: [
	'a set thing word! 'at set place pair!
	(repend drawing ['translate place models/:thing])
]

parse scene [some sentence]

view/tight [
	title "Scene"
	base 400x260 sky draw drawing
]
}
			{One dialect is translated to another one, *Draw*, in a single line of code.}
			task {Plant two more trees. Then invent something new: a cloud, a ball, a flower...}

		step "Add words to the language"
			{Trees do not have all the same size. Let the sentences say it:}
			code {Red [Title: "Scene" Needs: View]

scene: [
	a big sun at 330x60
	a house at 200x200
	a tree at 70x210
	a small tree at 125x225
	a small tree at 280x220
]

models: [
	sun	  [fill-pen gold circle 0x0 32]
	house [
		fill-pen wheat box -45x-50 45x40
		fill-pen brick polygon -58x-50 0x-98 58x-50
		fill-pen brown box -12x0 12x40
	]
	tree  [
		fill-pen brown box -6x-10 6x40
		fill-pen leaf circle 0x-30 32
	]
]

drawing: copy [pen off]

sentence: [
	(size: 1)
	'a opt ['big (size: 1.4) | 'small (size: 0.6)]
	set thing word! 'at set place pair!
	(model: select models thing)
	(repend drawing [
		'translate place reduce ['scale size size model]
	])
]

parse scene [some sentence]

view/tight [
	title "Scene"
	base 400x260 sky draw drawing
]
}
			task {Accept `tiny` too, for a size of 0.3.}

		step "Say what is wrong"
			{Whoever writes a scene can make mistakes. Keep the start of each sentence, to show the one that failed.}
			code {Red [Title: "Scene"]

scene: [
	a sun at 330x60
	a house on 200x200
	a tree at 70x210
]

sentence: [
	start:
	'a set thing word! 'at set place pair!
]

unless parse scene [some sentence][
	print "I do not understand:"
	print mold/only copy/part start 4
]
}
			{`start:` marks the current position, as in a drawing. The message shows the four values that follow it.}

		step "Make it live"
			{The scene can also come from a text that the user types. `load` turns it into a block, then your
				dialect does the rest.}
			code {Red [Title: "Scene" Needs: View]

models: [
	sun	  [fill-pen gold circle 0x0 32]
	house [
		fill-pen wheat box -45x-50 45x40
		fill-pen brick polygon -58x-50 0x-98 58x-50
		fill-pen brown box -12x0 12x40
	]
	tree  [
		fill-pen brown box -6x-10 6x40
		fill-pen leaf circle 0x-30 32
	]
]

sentence: [
	(size: 1)
	'a opt ['big (size: 1.4) | 'small (size: 0.6)]
	set thing word! if (find models thing)
	'at set place pair!
	(model: select models thing)
	(repend drawing [
		'translate place reduce ['scale size size model]
	])
]

draw-scene: func [text [string!]][
	drawing: copy [pen off]
	attempt [parse load/all text [some sentence]]
	canvas/draw: drawing
]

view/flags [
	title "Scene"
	below
	story: area 400x90 {a big sun at 330x60
a house at 200x190
a tree at 70x200
a small tree at 125x215} on-change [draw-scene face/text]
		react [face/size/x: face/parent/size/x - 20]
	canvas: base 400x240 sky
		react [face/size: face/parent/size - 20x120]
	do [draw-scene story/text]
] 'resize
}
			{You made a language and its live editor, in forty lines. Now think of your own work: which small
				language would make it simpler?}
	]

	lesson "Forms from a description" "Say what you ask, get a window" [
		step "What you would like to write"
			{A program often asks the same kinds of things. Let's describe the questions, and nothing else. The rule
				comes after, and it follows the description word by word:}
			code {Red [Title: "Questions"]

order: [
	"Your name"		text
	"How many?"		number
	"Size"			one of ["Small" "Medium" "Large"]
	"Gift wrapped"	yes or no
]

question: [
	set label string! [
		  'text
		| 'number
		| 'one 'of set choices block!
		| 'yes 'or 'no
	]
	(print ["Question:" label])
]

print parse order [some question]
}

		step "From words to widgets"
			{Each kind of question has its widget. So the rule writes some VID code, a dialect that you know, and `view`
				shows it:}
			code {Red [Title: "Form" Needs: View]

order: [
	"Your name"		text
	"How many?"		number
	"Size"			one of ["Small" "Medium" "Large"]
	"Gift wrapped"	yes or no
]

question: [
	set label string! [
		  'text		(code: [field 200])
		| 'number	(code: [field 80])
		| 'one 'of set choices block! (
			code: compose/only [
				drop-list 200 data (choices) select 1
			]
		)
		| 'yes 'or 'no (code: [check])
	]
	(append form-code compose [
		text 200 (label) (code)
	])
]

form-code: [title "Order" below]
parse order [some question]

probe form-code
view form-code
}
			{Look in the console: a program has written this window. That is all that a tool to make forms does.}
			task {Add a question of the kind `date`, with the widget `calendar`.}

		step "The answers"
			{Each widget knows its question, in its field `extra`. When it changes, it writes its answer in a map:}
			code {Red [Title: "Answers" Needs: View]

order: [
	"Your name"		text
	"How many?"		number
	"Size"			one of ["Small" "Medium" "Large"]
	"Gift wrapped"	yes or no
]

question: [
	set label string! [
		  'text (code: [
			field 200 on-change [
				put answers face/extra face/text
			]
		])
		| 'number (code: [
			field 80 on-change [
				put answers face/extra face/data
			]
		])
		| 'one 'of set choices block! (
			code: compose/only [
				drop-list 200 data (choices) on-change [
					size: pick face/data face/selected
					put answers face/extra size
				]
			]
		)
		| 'yes 'or 'no (code: [
			check on-change [
				put answers face/extra face/data
			]
		])
	]
	(append form-code compose [
		text 200 (label) (code) extra (label)
	])
]

answers: #[]
form-code: [title "Order" below]
parse order [some question]
append form-code [button "OK" [unview]]

view form-code
probe answers
}
			{Fill in the form, press OK, and read the console.}

		step "Another form, for free"
			{Put it all in a function, and you have a new tool. The first form took some work. The next ones take four
				lines:}
			code {Red [Title: "Forms" Needs: View]

question: [
	set label string! [
		  'text (code: [
			field 200 on-change [
				put answers face/extra face/text
			]
		])
		| 'one 'of set choices block! (
			code: compose/only [
				drop-list 200 data (choices) on-change [
					choice: pick face/data face/selected
					put answers face/extra choice
				]
			]
		)
		| 'yes 'or 'no (code: [
			check on-change [
				put answers face/extra face/data
			]
		])
	]
	(append form-code compose [
		text 200 (label) (code) extra (label)
	])
]

ask-form: function [
	"Shows a form and returns the answers"
	name		[string!]
	questions	[block!]
	return:		[map!]
][
	set 'answers make map! []
	set 'form-code compose [title (name) below]
	parse questions [some question]
	append form-code [button "OK" [unview]]
	view form-code
	answers
]

pizza: ask-form "Your pizza" [
	"Size"		one of ["Small" "Large"]
	"Olives"	yes or no
]
print ["A pizza:" mold pizza]

guest: ask-form "Who are you?" [
	"Name"		text
	"Color"		one of ["Red" "Blue" "Green"]
	"Coffee"	yes or no
]
print ["A guest:" mold guest]
}
			{The person who writes the questions does not need to know VID, nor Red. That is what dialects are for.}
			task {Invent a form for your own work.}
	]

	lesson "A small theatre" "A cat, a dog, and a language for actors" [
		step "The play"
			{Here is a language for the theatre, with three verbs. A rule reads a sentence, and it starts with the
				name of an actor:}
			code {Red [Title: "The play"]

play: [
	cat enters at 100
	cat says "Is anybody here?"
	dog enters at 260
	dog says "Woof!"
	cat walks to 200
	cat says "Nice to meet you."
]

sentence: [
	set name word! [
		  'enters 'at set place integer!
			(print [name "comes in at" place])
		| 'walks 'to set place integer!
			(print [name "goes to" place])
		| 'says set line string!
			(print [name "says:" line])
	]
]

print parse play [some sentence]
}

		step "On the stage"
			{Now the names `cat` and `dog` are the names of two widgets, so `get name` gives the actor itself. The
				button plays only one sentence, and the word `after` notes where the next one starts:}
			code {Red [Title: "On the stage" Needs: View]

play: [
	cat enters at 100
	cat says "Is anybody here?"
	dog enters at 260
	dog says "Woof!"
	cat walks to 200
	cat says "Nice to meet you."
]

sentence: [
	set name word! (actor: get name) [
		  'enters 'at set place integer! (
			actor/offset/x: place
			actor/visible?: yes
		)
		| 'walks 'to set place integer! (
			actor/offset/x: place
		)
		| 'says set line string! (
			bubble/text: line
			bubble/offset/x: actor/offset/x - 45
		)
	]
]

view/tight [
	title "On the stage"
	size 420x200
	style animal: base 60x70 glass hidden
	at 0x0 base 420x200 linen draw [
		pen off fill-pen sienna box 0x160 420x200
	]
	at 0x95 cat: animal draw [
		pen off fill-pen orange
		triangle 14x14 16x32 26x20
		triangle 46x14 44x32 34x20
		circle 30x30 16 ellipse 17x42 26x26
		fill-pen white circle 24x28 4 circle 36x28 4
		fill-pen black circle 24x28 2 circle 36x28 2
	]
	at 0x95 dog: animal draw [
		pen off fill-pen brown
		ellipse 6x14 14x30 ellipse 40x14 14x30
		circle 30x28 17 ellipse 16x42 28x26
		fill-pen white circle 24x25 4 circle 36x25 4
		fill-pen black circle 24x25 2 circle 36x25 2
	]
	at 20x50 bubble: base 150x34 white
	at 330x10 button 80 "Next" [
		parse play [sentence after: to end]
		play: after
	]
]
}
			{A block is a series, so `play` simply moves forward in the text, like a finger on a page.}

		step "The show"
			{A timer replaces the button. It reads the next sentence when the present one is finished. The verb
				`jumps` is new, and `repeat` too: it copies its block several times just in front of the rest of the
				play.}
			code {Red [Title: "Theatre" Needs: View]

play: [
	cat enters at 60
	cat walks to 130
	cat says "Hello, dog!"
	dog enters at 330
	dog says "Woof!"
	repeat 2 [cat jumps]
	dog walks to 230
	cat says "Shall we dance?"
	repeat 3 [
		dog jumps
		cat jumps
	]
	dog walks to 200
	cat says "The end"
]

goal: none
jump: 0
pause: 0

sentence: [
	'repeat set count integer! set part block! after:
	(loop count [insert after part])
	| set name word! (actor: get name) [
		  'enters 'at set place integer! (
			actor/offset/x: place
			actor/visible?: yes
		)
		| 'walks 'to set goal integer!
		| 'jumps (jump: 30)
		| 'says set line string! (
			bubble/text: line
			bubble/offset/x: actor/offset/x - 45
			bubble/visible?: yes
			pause: 90
		)
	]
]

go-on: func ["Continues the play a little"][
	case [
		goal [
			step: max -2 min 2 goal - actor/offset/x
			actor/offset/x: actor/offset/x + step
			if step = 0 [goal: none]
		]
		jump > 0 [
			jump: jump - 1
			height: 30 - jump * jump / 5
			actor/offset/y: 95 - to integer! height
		]
		pause > 0 [pause: pause - 1]
		not tail? play [
			bubble/visible?: no
			unless parse play [sentence after: to end][
				print ["What is this?" copy/part play 3]
				after: tail play
			]
			play: after
		]
	]
]

view/tight [
	title "A small theatre"
	size 420x200
	style animal: base 60x70 glass hidden
	at 0x0 base 420x200 rate 60 on-time [go-on] draw [
		pen off
		fill-pen linear 255.235.180 240.180.110 0x0 0x160
		box 0x0 420x160
		fill-pen sienna box 0x160 420x200
		fill-pen crimson box 0x0 30x200 box 390x0 420x200
		fill-pen brick box 8x0 14x200 box 400x0 406x200
	]
	at 0x95 cat: animal draw [
		pen off fill-pen orange
		triangle 14x14 16x32 26x20
		triangle 46x14 44x32 34x20
		circle 30x30 16 ellipse 17x42 26x26
		fill-pen white circle 24x28 4 circle 36x28 4
		fill-pen black circle 24x28 2 circle 36x28 2
	]
	at 0x95 dog: animal draw [
		pen off fill-pen brown
		ellipse 6x14 14x30 ellipse 40x14 14x30
		circle 30x28 17 ellipse 16x42 28x26
		fill-pen white circle 24x25 4 circle 36x25 4
		fill-pen black circle 24x25 2 circle 36x25 2
	]
	at 0x40 bubble: base 150x34 white hidden
]
}
			{Change the play, and run it again. A child can do it, and nobody has to touch the rest of the program.}
			task {Add the verb `leaves`, then a third actor.}
	]

	lesson "Macros" "Programs that change your program" [
		step "New units"
			{Before a script runs, Red reads it once more, looking for *macros*. A macro is a rule and a function.
				When the rule is found in the code, the result of the function takes its place:}
			code {Red [Title: "Units"]

#macro [number! 'minutes] func [start end][
	start/1 * 60
]
#macro [number! 'hours] func [start end][
	start/1 * 3600
]

print ["A film lasts" 2 hours + 5 minutes "seconds"]
print ["An egg takes" 3 minutes "seconds"]
}
			{`start` is the place of the first value that was found, so `start/1` is the number. The rule is written for
				`parse`, as you can see.}
			task {Add `days`, or a unit that you use at work.}

		step "See the new code"
			{`expand-directives` applies the macros to a block, and shows what would run. Run the script first, then
				try:}
			try {expand-directives [
	wait 2 minutes
	print "Tea is ready"
]}
			{The program that runs only contains `120`. The macro did its work before, so it takes no time later.}

		step "A new statement"
			{A function gives a block when several values must be put there. Here, `exchange a b` becomes a line
				that nobody likes to write:}
			code {Red [Title: "Exchange"]

#macro ['exchange word! word!] func [start end][
	names: reduce [start/2 start/3]
	compose/deep [
		set [(names)] reduce [(reverse copy names)]
	]
]

left: "tea"
right: "coffee"

exchange left right

print ["left:" left "right:" right]
}
			try {expand-directives [exchange x y]}

		step "Decide before running"
			{`#if` keeps or removes a part of the code, and `#do keep` puts there the result of a calculation. In a
				compiled program, this happens on your computer, and not on the one of the user.}
			code {Red [Title: "Before"]

print ["Prepared on" #do keep [now/date]]

#either system/platform = 'Web [
	print "This version is for a web page."
][
	print "This version is for a computer."
]
}
			{Functions and dialects are enough for most needs. Keep macros for the cases where you would like Red
				itself to have one more word.}
	]
]
