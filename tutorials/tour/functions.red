Red [
	Title: "The tour, chapter: Functions and objects"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter functions "Functions and objects" "Words of your own"

	lesson "Make your own words" "Functions, and functions that take code" [
		step "A new word"
			{`func` makes a function from two blocks: its arguments, then its code. A word receives the result, as
				it would receive any other value.}
			code {Red [Title: "Functions"]

greet: func [name][
	print ["Hello" name]
]

greet "Nina"
greet "Bob"
}
			{After the script, the function is still there. Use it from the console:}
			try {greet "you"}

		step "The last value is the result"
			{A function returns its last value, so there is usually no `return` to write.}
			try {double: func [n][n * 2]}
			try {double 21}
			{The same goes for `either` or `case`. In Red, everything is an expression:}
			try {print either now/time < 12:00 [
	"Good morning"
][
	"Good afternoon"
]}

		step "Types and documentation"
			{You can say which types an argument accepts, and what it is for. Both are optional.}
			code {Red [Title: "Functions"]

area: func [
	"Computes the area of a rectangle"
	width  [number!] "In meters"
	height [number!] "In meters"
][
	width * height
]
}
			try {area 3 4}
			try {area 3 "four"}
			{Your function is now in the help, like the ones of Red:}
			try {? area}

		step "Your own options"
			{A name that starts with a slash adds an option. It is true when the caller asks for it.}
			code {Red [Title: "Functions"]

greet: func [name /loud][
	message: rejoin ["Hello " name "!"]
	if loud [uppercase message]
	print message
]

greet "Nina"
greet/loud "Nina"
}
			{Here, `message` can be seen by the whole program. With `function` instead of `func`, the words that
				receive a value stay inside the function.}

		step "Functions that take code"
			{Since code is a value, a function can receive some. Do you miss a control structure? Write it.}
			code {Red [Title: "Functions"]

twice: func [code [block!]][
	do code
	do code
]

twice [print "Knock"]
print "Who is there?"
}
			task {Write `thrice` in the editor, then run your script. It should work like `twice`, but three times.}
	]

	lesson "Inside a function" "Local words, options, several results" [
		step "Words that stay inside"
			{`function` keeps the words that receive a value inside the function. The rest of the program does not
				see them.}
			code {Red [Title: "Local words"]

total: 100

add-all: function [numbers [block!]][
	total: 0
	foreach number numbers [total: total + number]
	total
]

print add-all [1 2 3]
print total
}
			{There are two words called `total` here. Replace `function` with `func`, and run it again: now there is
				only one, and the function changes it.}
			{To do this for some words only, name them after `/extern`: `function [numbers /extern total]`.}

		step "Options with a value"
			{An option can bring its own arguments. When the caller does not use it, they are `none`.}
			code {Red [Title: "Options"]

draw-line: function [
	"Prints a line of characters"
	length [integer!]
	/with
		character [char!] "Instead of a dash"
][
	loop length [prin any [character #"-"]]
	print ""
]

draw-line 20
draw-line/with 20 #"*"
}
			{Here is `any` again, with a default value.}
			task {Add an option `/twice`, which prints the line two times.}

		step "Leave early"
			{A function gives its last value. With `return`, it stops and gives a value at once. With `exit`, it only
				stops.}
			code {Red [Title: "Leave early"]

describe-age: func [age [integer!]][
	if age < 0 [return "not born yet"]
	if age < 18 [return "young"]
	"grown up"
]

print describe-age 12
print describe-age 45
print describe-age -3
}

		step "Several results"
			{A function returns one value, but this value can be a block. `set` gives its parts to several words:}
			code {Red [Title: "Several results"]

find-limits: function [numbers [block!]][
	sorted: sort copy numbers
	reduce [first sorted last sorted]
]

set [low high] find-limits [12 3 45 7]

print ["From" low "to" high]
}
			{Why `copy`? Without it, `sort` would change the block of the caller.}

		step "A function that calls itself"
			{In this family, a person can be followed by a block with their children, who can have children too.
				When the function finds a block, it calls itself:}
			code {Red [Title: "Family"]

family: [
	"Ada" [
		"Bob" ["Cleo" "Dan"]
		"Eve" ["Finn" ["Gus"]]
	]
]

show-people: function [people [block!] level [integer!]][
	foreach person people [
		either block? person [
			show-people person level + 1
		][
			loop level [prin "    "]
			print person
		]
	]
]

show-people family 0
}
			task {Zoe is the sister of Gus. Add her to the family, with a child of her own.}
	]

	lesson "Functions are values" "Give them, keep them, make them" [
		step "Give a function"
			{The argument of a function can be a function. A colon before its name gives it without calling it:}
			code {Red [Title: "Change all"]

change-all: function [
	"Applies a function to each value"
	values [block!]
	action [any-function!]
][
	collect [
		foreach value values [keep action value]
	]
]

print change-all [1 4 9] :square-root
print change-all ["red" "blue"] :uppercase
print change-all [1 4 9] func [n][n * 10]
}
			{The last one has no name. You can write a function at the place where it is needed.}

		step "Look inside"
			{A function is made of blocks, and Red shows them to you:}
			try {double: func [n][n * 2]}
			try {body-of :double}
			try {spec-of :double}
			{This works for the functions of Red that are written in Red:}
			try {source second}
			try {source rejoin}

		step "Make a function"
			{Since its body is a block, a function can write another function. `compose` puts a value in it:}
			code {Red [Title: "Multiply"]

make-multiplier: func [count [number!]][
	func [n [number!]] compose [n * (count)]
]

double: make-multiplier 2
add-tax: make-multiplier 1.2

print double 21
print add-tax 100
}
			{Look at what it wrote:}
			try {body-of :add-tax}

		step "Make an operator"
			{`+` stands between its two arguments. Your functions can do that as well:}
			code {Red [Title: "Operators"]

times: make op! func [
	count [integer!]
	code [block!]
][
	loop count [do code]
]

3 times [prin "Hip "]
print "hurray!"
}
			{This looks like a new syntax, but it is only a value of the type `op!`.}
			task {Make an operator `between`, so that `7 between [5 9]` is true.}

		step "Functions in a map"
			{A small robot with four commands. Each one is a name and its code. Run it, then answer in the console:}
			code {Red [Title: "Robot"]

random/seed now/time/precise

commands: #[
	"time" [print now/time]
	"dice" [print random 6]
	"joke" [print "Why did the byte cry? It lost a bit."]
	"stop" [print "Good night."]
]

print ["I know:" keys-of commands]

until [
	answer: ask "What now? "
	do any [select commands answer [print "Sorry?"]]
	answer = "stop"
]
}
			task {Teach it two other commands.}
	]

	lesson "Your own loops" "Functions that receive words and code" [
		step "Code as an argument"
			{`loop` and `if` are functions, and their code comes in a block. So you can write others:}
			code {Red [Title: "Sometimes"]

random/seed now/time/precise

sometimes: func ["Once out of two" code [block!]][
	if random true [do code]
]

loop 10 [
	prin "A cat. "
	sometimes [prin "It says meow. "]
]
}
			{`random` works with `true` too: it gives `true` or `false`.}

		step "A word as an argument"
			{In `repeat n 5 [...]`, the first argument is a word that has no value yet. How is it possible? An
				apostrophe in front of an argument means: do not evaluate it.}
			code {Red [Title: "Count down"]

count-down: func [
	'word
	start [integer!]
	code [block!]
][
	while [start > 0][
		set word start
		do code
		start: start - 1
	]
]

count-down n 5 [print ["Still" n]]
}
			{`set word start` gives a value to `n`, the word that you have chosen.}

		step "A loop with a step"
			{There is no such loop in Red: count from a value to another one, with steps of any size. Now there is one.}
			code {Red [Title: "Steps"]

count-from: func [
	'word start end step
	code [block!]
][
	while [start <= end][
		set word start
		do code
		start: start + step
	]
]

count-from n 0 100 25 [print n]
count-from hour 9:00 11:00 0:30 [print hour]
}
			{Nothing in this function says that the values are numbers, so it counts hours as well. It can count
				dates too.}
			task {Print one date per week, from now to the end of next month.}

		step "Wait for something"
			{Some games and tests need to try again until it works. Here is a loop for this:}
			code {Red [Title: "Try again"]

random/seed now/time/precise

try-times: func [
	"Evaluates a block until it returns a true value"
	count [integer!]
	code [block!]
][
	repeat n count [
		if do code [return n]
	]
	none
]

turns: try-times 100 [6 = random 6]
print ["It took" turns "throws to get a 6."]
}
			{`return` leaves the loop and the function together.}
			{In Red, the loops are a part of your program, like the rest. When some code comes back again and again
				in your scripts, with only a small difference, give it a name.}
	]

	lesson "Objects" "Data and functions together" [
		step "Make one"
			{`object` makes an object from a block. There is no class to write first.}
			try {cat: object [name: "Felix" age: 3]}
			try {cat/name}
			try {cat/age: cat/age + 1}
			try {cat}
			{Its words are its own: this `name` has nothing to do with other words called `name`.}

		step "Things it can do"
			{An object can hold functions, which use its words directly.}
			code {Red [Title: "Account"]

account: object [
	owner: "Nina"
	balance: $0

	deposit: func [amount [money!]][
		balance: balance + amount
	]
	describe: does [
		print [owner "has" balance]
	]
]

account/deposit $50
account/deposit $20
account/describe
}
			try {account/balance}
			task {Add a function `withdraw`. It must refuse to go below zero.}

		step "Another one like it"
			{`make` copies an object, and changes or adds what you write. The first object is the model of the
				second one:}
			code {Red [Title: "Two accounts"]

account: object [
	owner: "Nina"
	balance: $70

	deposit: func [amount [money!]][
		balance: balance + amount
	]
	describe: does [
		print [owner "has" balance]
	]
]

other: make account [owner: "Bob"]

account/describe
other/describe
}
			try {other/deposit $5}
			try {other/describe}
			try {account/describe}
			{Each one has its own balance. The new account started with a copy of the $70.}

		step "The same, but different"
			{A new object can replace a function of its model:}
			code {Red [Title: "Farm"]

animal: object [
	name: "Something"
	noise: "..."
	talk: does [print [name "says" noise]]
]

dog: make animal [name: "Rex" noise: "woof"]
cow: make animal [name: "Bella" noise: "moo"]
fish: make animal [
	name: "Bubbles"
	talk: does [print [name "looks at you"]]
]

foreach one reduce [dog cow fish][one/talk]
}
			{The loop does not ask who is who. It says `talk` to each one.}
			task {Add an animal that says its noise three times.}

		step "Look inside"
			{An object is also a list of words and values:}
			try {cat: object [name: "Felix" age: 3]}
			try {words-of cat}
			try {values-of cat}
			try {foreach word words-of cat [
	print [word "=" cat/:word]
]}
			{Is there such a word in it? `in` returns it, or `none`:}
			try {in cat 'age}
			try {in cat 'owner}
			{And `set` fills an object in one go:}
			try {set cat ["Tom" 5]}
			try {cat}
	]

	lesson "Where words live" "One name, several meanings" [
		step "Two words, one name"
			try {name: "World"}
			try {cat: object [
	name: "Felix"
	talk: does [print ["I am" name]]
]}
			try {cat/talk}
			try {print ["I am" name]}
			{The same word gives two results. A word knows where it lives, its *context*: here an object, there the
				whole program.}

		step "Move some code"
			{A block of code is a list of words, and `bind` can give them another home:}
			try {name: "World"}
			try {cat: object [name: "Felix"]}
			try {code: [print ["I am" name]]}
			try {do code}
			try {do bind code cat}
			{Not a letter of the code has changed, only what its words mean. Few languages can do this, and dialects are
				made of it.}

		step "Work in an object"
			{With this idea, a short function lets you use the words of an object without a path:}
			code {Red [Title: "With"]

with: func [
	"Evaluates some code with the words of an object"
	place [object!]
	code  [block!]
][
	do bind code place
]

cat: object [name: "Felix" age: 3]

with cat [
	age: age + 1
	print [name "is" age]
]
}
			try {cat/age}

		step "Keep a secret"
			{`context` is another name for `object`. Here, it hides the word `count`, and `set` lets one function out:}
			code {Red [Title: "Secret counter"]

context [
	count: 0
	set 'next-ticket does [count: count + 1]
]

loop 3 [print ["Ticket" next-ticket]]
}
			{The counter is still there, but only `next-ticket` can reach it:}
			try {next-ticket}
			try {count}
			task {Add a function that starts again from zero.}

		step "A box for your tools"
			{Put the functions of a subject in one context. They can help each other, and they never disturb the
				words of other scripts.}
			code {Red [Title: "Tools"]

temperature: context [
	unit: "°C"

	to-celsius: func [degrees [number!]][
		round/to degrees - 32 * 5 / 9 0.1
	]
	describe: func [degrees [number!]][
		print [to-celsius degrees unit]
	]
]

temperature/describe 100
temperature/describe 32
}
			{This is how the libraries of Red are made: a file, and a context in it.}
	]

	lesson "When something goes wrong" "Errors are values too" [
		step "Read the message"
			{An error stops the script, and tells you what happened:}
			try {length? 5}
			{The first line says *what*. `Where` is the function that complained, and `Near` is the place in your code.}
			try {10 / 0}
			try {to integer! "abc"}

		step "Do without"
			{`attempt` evaluates a block. If there is an error, it returns `none` instead of stopping.}
			try {attempt [to integer! "12"]}
			try {attempt [to integer! "abc"]}
			{With `any`, you have a plan B:}
			try {any [attempt [to integer! "abc"] 0]}

		step "Catch it"
			{`try` returns the result, or the error itself, which is a value with several fields:}
			code {Red [Title: "Catch"]

foreach text ["10 / 4" "10 / 0" "10 / apple"][
	result: try [do text]
	either error? result [
		print [text "->" result/type result/id]
	][
		print [text "->" result]
	]
]
}
			{The loop goes on until the end, and nothing stops.}
			task {Add other texts to the list: some correct ones, and some wrong ones.}

		step "Complain yourself"
			{Your functions can also refuse something. Whoever calls them can catch the error, or read the message:}
			code {Red [Title: "Complain"]

bake: func [minutes [integer!]][
	if minutes > 60 [
		do make error! "Your cake is burning!"
	]
	print ["Baked for" minutes "minutes"]
]

bake 40
bake 90
print "This line is never printed"
}

		step "A calculator that never stops"
			{While you type, the calculation is not finished, so it is often wrong. It does not matter:}
			code {Red [Title: "Calculator" Needs: View]

view [
	title "Calculator"
	below
	field 280 "2 + 3 * 4" on-change [
		result: try [do face/text]
		answer/text: either any [
			error? result
			unset? :result
		]["..."][form result]
	]
	answer: text 280x40 font-size 18 "20"
]
}
			{It calculates with all the types of Red. Type `10:30 + 1:45`, `$20 * 3`, or `now/date + 30`.}
			task {Show the errors in red: `answer/font/color: red`. Do not forget the black for the results.}
	]

	lesson "Find a mistake" "Look at values, ask Red, and repair" [
		step "Look on the way"
			{`probe` shows a value and returns it. So you can put it in the middle of an expression, without
				changing the result:}
			try {print 10 + probe 3 * 4}
			{`??` shows a word and what it holds:}
			try {basket: [apple $2 pear $3]}
			try {?? basket}

		step "Ask Red"
			{`?` explains a function, and shows what an object or a type contains:}
			try {? remove-each}
			try {? tuple!}
			{With a text, it searches everywhere, in the names and in the explanations:}
			try {? "color"}

		step "Three mistakes"
			{There are three mistakes in this script. Run it, read the message, correct the line, and run it again.}
			code {Red [Title: "Broken"]

basket: [apple $2 pear $3 melon $7]
total: $0

foreach [fruit price] basket [
	print [fruit "costs" prise]
	total: total + price
]

print ["Total:" totol]
print ["Average:" total / length? basket]
}
			{The last mistake gives no message at all. Is $2 a good average for these prices?}
			task {When it is correct, the average is $4.}

		step "Write tests"
			{How do you know that a function works? Write what you expect. Each test is a piece of code and its
				result, in a block:}
			code {Red [Title: "Tests"]

double: func [n][n + n]

tests: [
	[double 4]    8
	[double 0]    0
	[double 1.5]  3.0
	[double 2x3]  4x6
	[double 5]    11
]

foreach [code expected] tests [
	word: either expected = do code ["ok "]["BAD"]
	print [word mold code]
]
}
			{Ten lines are enough for a testing tool, because the tests are data.}
			task {One test is wrong. Correct it, then write tests for another function.}
	]
]
