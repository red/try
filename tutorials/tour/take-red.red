Red [
	Title: "The tour, chapter: Take Red home"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter home "Take Red home" "Good habits, real programs"

	lesson "Write good Red" "Names, help, checks and speed" [
		step "Names that speak"
			{Red has no keywords: your words stand next to the ones of the language, in the same sentence. So a good
				name is worth more than a comment. These two parts do the same thing:}
			code {Red [Title: "Names"]

f: func [x][x * 1.2]
l: [10 20 30]
foreach i l [print f i]

add-tax: func [price][price * 1.2]
prices: [10 20 30]
foreach price prices [print add-tax price]
}
			{Three habits are enough:
				- the name of a function starts with a verb: `add-tax`, `show-list`, `find-answer`;
				- the name of a value is a noun, and a block is a plural: `price`, `prices`;
				- a question ends with a question mark: `empty?`, `finished?`.}

		step "Code that explains itself"
			{Write what a function does and which types it accepts, once, at the place where they are used. Red
				shows it to whoever asks, and refuses the wrong values:}
			code {Red [Title: "Help"]

add-tax: function [
	"Returns the price with the tax"
	price	[number! money!]
	/rate "Another tax than 20%"
		value [percent!]
	return: [number! money!]
][
	price * either rate [1 + value][1.2]
]
}
			try {? add-tax}
			try {add-tax $10}
			try {add-tax/rate $10 5%}
			try {add-tax "ten"}

		step "Check your work"
			{A program changes, and what worked yesterday may not work today. Write down what you expect, and let
				Red read it again after each change:}
			code {Red [Title: "Checks"]

add-tax: func [price][price * 1.2]

check: func [title [string!] tests [block!]][
	print [either all tests ["ok   "]["WRONG"] title]
]

check "a simple price"		[120.0 = add-tax 100]
check "nothing to pay"		[0.0 = add-tax 0]
check "money stays money"	[$12 = add-tax $10]
check "a bad idea"			[100 = add-tax 100]
}
			{The last one fails, and it says so. `all` evaluates each test of the block, and stops at the first one
				that is false.}

		step "Is it fast enough?"
			{Do not guess: measure. `time-it` gives the time that a block takes:}
			code {Red [Title: "Speed"]

join-all: function [][
	text: ""
	loop 2000 [text: rejoin [text "x"]]
]

append-all: function [][
	text: make string! 2000
	loop 2000 [append text "x"]
]
}
			try {time-it [join-all]}
			try {time-it [append-all]}
			{The first one copies the whole text at each turn, and the second one only adds to it. A good idea is
				often better than a fast computer.}
	]

	lesson "Cut a program in files" "Files, contexts, and one program at the end" [
		step "A second file"
			{When a program grows, put a part of it in another file. `do` runs it, and its words are there for the
				rest of the program. This script writes the second file itself, so that you can see both:}
			code {Red [Title: "Main" Needs: View]

write %shapes.red {Red [Title: "Shapes"]

house: [
	fill-pen wheat box 20x60 100x120
	fill-pen brick triangle 10x60 60x15 110x60
]
}

do %shapes.red

view [
	title "House"
	base 120x130 white draw house
]
}
			try {print read %shapes.red}
			{Each file starts with `Red` and a block, even when this block is empty.}

		step "A box for the words"
			{In a large program, two files may use the same word for two things. A `context` keeps the words of a part
				together, and the others reach them with a path:}
			code {Red [Title: "Contexts"]

write %prices.red {Red []

prices: context [
	total: $0

	add: func [price [money!]][total: total + price]
]
}

do %prices.red

total: "Mine, and nobody changes it"

prices/add $5
prices/add $7
print prices/total
print total
}
			{`add` exists in Red too, for the numbers. Inside of the context it is yours, and outside nothing has
				changed.}
			try {add 1 2}

		step "One program at the end"
			{With `#include` instead of `do`, the compiler puts the other files in the program itself. You work with ten
				files, and you give only one to your users:}
			in "main.red" {Red [Title: "Shop" Needs: View]

#include %prices.red
#include %windows.red

show-shop}
			{The interpreter accepts `#include` too, so the same script runs in both ways.}
	]

	lesson "Red/System, a taste" "The language under the language" [
		step "The same look, another level"
			{Red has a small sister, *Red/System*. It looks the same, but it works at the level of the C language:
				numbers of the processor, memory, addresses. It is compiled, and it is very fast. Red itself is made
				with it.}
			in "Red/System" {Red/System [Title: "Hello"]

total: 0
i: 1
while [i <= 10][
	total: total + i
	i: i + 1
]
print-line ["The sum is " total]}
			{Try Red has no compiler, so the code of this lesson is only here to be read. The next lesson shows where to
				find one.}

		step "A fast function for Red"
			{Most programs never need it. But when one function must be really fast, write it as a `routine`: a Red
				function with a body in Red/System, in the same file.}
			in "Red" {Red [Title: "Fast"]

count-bits: routine [
	"Counts the bits that are set"
	number	[integer!]
	return: [integer!]
	/local
		total [integer!]
][
	total: 0
	while [number <> 0][
		total: total + (number and 1)
		number: number >>> 1
	]
	total
]

print count-bits 255}
			{The types are not only a protection here: the compiler needs them to choose the instructions of the
				processor.}

		step "Use the libraries of the system"
			{Red/System also calls the functions of any C library, without a tool or a second language. You describe the
				function, and it is yours:}
			in "Red/System" {Red/System [Title: "C library"]

#import [
	LIBC-file cdecl [
		absolute-value: "abs" [
			number	[integer!]
			return: [integer!]
		]
	]
]

print-line absolute-value -42}
			{From the windows of the system to the pixels of a picture, one family of languages is enough. To know
				more, read its [specification](https://static.red-lang.org/red-system-specs.html).}
	]

	lesson "Take Red home" "One file, no installation" [
		step "The same code on your computer"
			{Red is a single file, for Windows, macOS and Linux. There is nothing to install: [download
				it](https://www.red-lang.org/p/download.html), run it, and you have the same console as here.}
			{The windows use the widgets of your system, and your scripts can read and write your files.}
			in "Command line" {red hello.red}

		step "Make a program from your script"
			{Red also has a compiler. It makes one small executable file, with no dependency to deliver.}
			in "Command line" {redc -r hello.red}
			{It can also compile for the other systems, from yours:}
			in "Command line" {redc -r -t Windows hello.red
redc -r -t Darwin hello.red
redc -r -t Linux-ARM hello.red}
			{Try Red is a Red program too. Its windows, its editor, its console and its drawings are made with what you
				have just learned.}

		step "Where to go now"
			{Three places to visit:
				- the [examples](https://github.com/red/code) of the community, that you can run and change;
				- the [documentation](https://github.com/red/docs/blob/master/en/SUMMARY.adoc) of the dialects and of the
				types of values;
				- the [source code](https://github.com/red/red) of Red, where questions and contributions are welcome.}
			{The best way to learn is to make something small that you need. Have fun!}
	]
]
