Red [
	Title: "Lessons for those who know JavaScript"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]

[
	chapter javascript "From JavaScript to Red" "What you know, said in Red"

	lesson "The same things, said otherwise" "Values, functions, loops and objects" [
		step "Variables"
			in "JavaScript" {let price = 12.5
const city = "Oslo"}
			try {price: 12.5}
			try {city: "Oslo"}
			{A colon after a word gives it a value. There is no `let`, no `const`, and no semicolon at the end of the line: in
				Red, a semicolon starts a comment.}
			{A name can contain a dash, so put spaces around the operators:}
			try {last-price: price - 2}

		step "Texts"
			in "JavaScript" {`Hello ${name}!`}
			{`rejoin` evaluates the values of a block, and joins them.}
			try {name: "Nina"}
			try {rejoin ["Hello " name "!"]}
			{`print` replaces `console.log`. It takes a block too, and puts a space between the values.}
			try {print [name "has" 2 + 3 "messages"]}

		step "Functions"
			in "JavaScript" {const surface = (w, h) => w * h
surface(4, 3)}
			try {surface: func [w h][w * h]}
			try {surface 4 3}
			{The arguments need no parentheses and no commas. The last value is the result, as in an arrow function.}
			{You can add types, which Red checks at each call:}
			try {surface: func [
	w [number!]
	h [number!]
][
	w * h
]}
			try {surface 4 "3"}

		step "Conditions"
			in "JavaScript" {if (hour < 12) {
  console.log("Good morning")
} else {
  console.log("Good evening")
}}
			{`if` takes a condition and a block. `either` takes two blocks, the second one for `else`.}
			try {hour: 9}
			try {if hour < 12 [print "Good morning"]}
			try {either hour < 12 [
	print "Good morning"
][
	print "Good evening"
]}
			{Both return a value, so Red does not need `? :`.}
			try {print either hour < 12 ["AM"]["PM"]}

		step "Loops"
			in "JavaScript" {for (const name of names) {
  console.log(name)
}}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {foreach name names [print name]}
			{The first element has the number 1:}
			try {repeat i 3 [print [i names/:i]]}
			{`collect` replaces `map` and `filter`:}
			try {collect [
	foreach n [1 2 3 4][
		if n > 2 [keep n * n]
	]
]}

		step "Arrays and objects"
			in "JavaScript" {const user = {
  name: "Nina",
  tags: ["admin"]
}}
			{A block replaces the array. A *map* replaces an object that only holds values:}
			try {user: #[name: "Nina" tags: ["admin"]]}
			{A path reads or changes any value inside:}
			try {user/name}
			try {append user/tags "author"}
			try {user/tags/2}
			try {user/town: "Oslo"}
			try {user}
	]

	lesson "What will surprise you" "Five differences to know from the start" [
		step "From left to right"
			in "JavaScript" {2 + 3 * 4    // 14}
			try {2 + 3 * 4}
			{No operator has priority over another one: Red reads from left to right.}
			{*It is a huge improvement for programmers*: there are no priorities to remember. JavaScript ranks its
				operators on 18 levels, and you need this table in mind to write a line, then each time you read one.
				In Red, one rule replaces it, for all the operators, even the ones that you create.}
			{Parentheses do the rest:}
			try {2 + (3 * 4)}
			{The argument of a function includes the operators that follow it:}
			try {absolute 3 - 10}
			{So put the call in parentheses when you want to continue after it:}
			try {(absolute 3 - 10) + 1}

		step "True, false and equal"
			in "JavaScript" {if (0) ...    // false
"10" == 10    // true}
			{Only `false` and `none` are false. Zero, an empty text and an empty block are true.}
			try {if 0 [print "Zero is true"]}
			{Nothing is converted to be compared:}
			try {"10" = 10}
			{Blocks are compared by their contents:}
			try {[1 [2 3]] = [1 [2 3]]}
			{And texts without the case of their letters, unless you use `==`:}
			try {"Red" = "RED"}
			try {"Red" == "RED"}

		step "A literal is one value"
			in "JavaScript" {const list = []    // a new array}
			{JavaScript makes a new array each time it evaluates this line. In Red, the brackets of your code *are* the
				value, and each call finds the same one:}
			code {Red [Title: "Literals"]

add-item: func [item /local list][
	list: []
	append list item
]

probe add-item "tea"
probe add-item "milk"
}
			{The second call finds the item of the first one. The same is true for texts.}
			task {Write `list: copy []` in the function, and run it again. This gives a new block to each call.}

		step "Positions"
			in "JavaScript" {letters.indexOf("c")    // 2}
			{`find` does not return a number. It returns the same list, seen from the place of the value:}
			try {letters: [a b c d e]}
			try {place: find letters 'c}
			{The other functions work from this place:}
			try {copy/part place 2}
			try {insert place 'x}
			try {letters}
			{This is why Red programs seldom calculate an index.}

		step "Objects without classes"
			in "JavaScript" {class User {
  constructor(name) { this.name = name }
  hello() { console.log("I am", this.name) }
}}
			{A block of code makes an object. `make` also makes an object from another one, with some changes.}
			code {Red [Title: "Objects"]

user: object [
	name: "Nina"
	hello: func [][
		print ["I am" name]
	]
]

bob: make user [name: "Bob"]

user/hello
bob/hello
}
			{There is no class, no `new` and no `this`: in the function, `name` is the field of its object.}
			try {bob/name: "Robert"}
			try {bob/hello}
	]

	lesson "Values and types" "Types, conversions and nothing" [
		step "The type of a value"
			in "JavaScript" {typeof 12          // "number"
typeof "Nina"      // "string"
typeof [1, 2]      // "object"}
			try {type? 12}
			try {type? "Nina"}
			try {type? [1 2]}
			{The answer is a value too, so you can compare it. Each type also has its own question:}
			try {string? "Nina"}
			try {number? 12.5}
			{JavaScript has eight types. Red has about fifty, because a date, a file or a color is not a text:}
			try {type? 25-Dec-2026}
			try {type? %photo.png}

		step "Conversions"
			in "JavaScript" {Number("42") + 1    // 43
String(42) + 1      // "421"
"42" * 1            // 42}
			{Red does not turn a text into a number by itself. You ask for it with `to`:}
			try {"42" + 1}
			try {1 + to integer! "42"}
			try {append to string! 42 1}
			{`load` reads a text as the console does, and finds the type by itself:}
			try {load "42"}
			try {load "10:30"}
			{A conversion that fails is an error, not `NaN`. With `attempt`, the result is `none`:}
			try {to integer! "four"}
			try {attempt [to integer! "four"]}

		step "Nothing"
			in "JavaScript" {let town;           // undefined
let city = null;}
			{Red has only one "nothing", which is `none`. It is false in a condition:}
			try {city: none}
			try {unless city [print "No city"]}
			{A word that never received a value is an error, so you find a typing mistake at once:}
			try {contry}
			{`value?` asks the question without an error:}
			try {value? 'contry}

		step "Several values at once"
			in "JavaScript" {let [x, y] = [10, 20];
[x, y] = [y, x];}
			{`set` gives values to several words:}
			try {set [x y] [10 20]}
			{`reduce` evaluates each value of a block. With it, two words can exchange their values:}
			try {set [x y] reduce [y x]}
			try {print [x y]}
			{And `const`? There is none: any word can receive another value.}
	]

	lesson "Numbers" "Operators, rounding, percents and chance" [
		step "Operators"
			in "JavaScript" {7 / 2         // 3.5
7 % 2         // 1
2 ** 10       // 1024
count += 1;}
			try {7 / 2}
			try {7 % 2}
			try {2 ** 10}
			{There is no `+=` and no `++`:}
			try {count: 10}
			try {count: count + 1}

		step "Whole or not"
			in "JavaScript" {Number.isInteger(6 / 2)    // true
0.1 + 0.2 === 0.3          // false}
			{Red has two types for these numbers, `integer!` and `float!`. The result of a calculation gets the right one:}
			try {type? 6 / 2}
			try {type? 7 / 2}
			{A float is not always exact. `=` accepts this, `==` does not:}
			try {0.1 + 0.2}
			try {0.1 + 0.2 = 0.3}
			try {0.1 + 0.2 == 0.3}

		step "Math"
			in "JavaScript" {Math.round(3.7)         // 4
Math.floor(3.7)         // 3
Math.max(3, 8)          // 8
Math.abs(-5)            // 5
Math.PI.toFixed(2)      // "3.14"}
			try {round 3.7}
			try {round/floor 3.7}
			try {max 3 8}
			try {absolute -5}
			{`round/to` takes the step that you want:}
			try {round/to 3.14159 0.01}
			try {round/to 17 5}
			{And numbers have their questions too:}
			try {even? 10}
			try {negative? -3}

		step "Percents and prices"
			in "JavaScript" {80 * 15 / 100          // 12
0.10 + 0.20 === 0.30   // false}
			{A number can carry its unit:}
			try {80 * 15%}
			try {$80 * 15%}
			{The type `money!` is made for prices. It counts exactly:}
			try {$0.10 + $0.20 == $0.30}
			{A size or a position is one value with two numbers:}
			try {640x480 / 2}

		step "Chance"
			in "JavaScript" {Math.floor(Math.random() * 6) + 1}
			try {random 6}
			{The argument is the greatest result. It can also be a decimal number, a color or a list:}
			try {random 1.0}
			try {random 255.255.255}
			try {random [1 2 3 4 5]}
			try {random/only ["Nina" "Bob" "Zoe"]}
			{Red gives the same series each time it starts, which helps to find mistakes. For a real surprise, start from the
				time:}
			try {random/seed now/time/precise}
			task {Throw two dice and print their sum: `print (random 6) + random 6`.}
	]

	lesson "Strings" "Search, cut, change, split and join" [
		step "A list of characters"
			in "JavaScript" {const phrase = "Learn Red";
phrase.length       // 9
phrase[0]           // "L"
phrase.at(-1)       // "d"}
			try {phrase: "Learn Red"}
			try {length? phrase}
			try {phrase/1}
			try {last phrase}
			{`#"L"` is a character. The functions of the lists work for the texts too:}
			try {reverse "Red"}
			try {sort "hello"}

		step "Search"
			in "JavaScript" {phrase.includes("Red")        // true
phrase.indexOf("Red")         // 6
phrase.startsWith("Learn")    // true}
			{`find` replaces the three. It returns the text from the place that it found, or `none`:}
			try {phrase: "Learn Red"}
			try {find phrase "Red"}
			try {find phrase "Java"}
			try {find/match phrase "Learn"}
			{Any text is true in a condition, so there is nothing to compare:}
			try {if find phrase "Red" [print "Found"]}
			try {index? find phrase "Red"}

		step "Cut"
			in "JavaScript" {phrase.slice(0, 5)     // "Learn"
phrase.slice(6)        // "Red"
"  Red ".trim()        // "Red"}
			try {phrase: "Learn Red"}
			try {copy/part phrase 5}
			try {copy skip phrase 6}
			try {trim "  Red "}
			{No need to count: `copy/part` also accepts a place, and `find/tail` gives the place after what it found.}
			try {copy/part phrase find phrase " "}
			try {find/tail phrase " "}

		step "Change"
			in "JavaScript" {phrase.toUpperCase()
phrase.replace("Red", "to draw")
"-".repeat(20)}
			{In JavaScript, a string never changes. In Red, it does. Make a copy when you want to keep the first one:}
			try {phrase: "Learn Red"}
			try {uppercase copy phrase}
			try {replace copy phrase "Red" "to draw"}
			try {phrase}
			try {append phrase " today"}
			try {phrase}
			{`append/dup` repeats:}
			try {append/dup "" "-" 20}

		step "Split and join"
			in "JavaScript" {"tea,milk".split(",");
["tea", "milk"].join(", ");}
			try {split "tea,milk,bread" ","}
			{`rejoin` joins values, and `form` puts a space between them:}
			try {rejoin ["tea" 4 2]}
			try {form ["tea" "milk" "bread"]}
			{For another separator, put it before each value, then skip the first one with `next`:}
			code {Red [Title: "Join"]

join-list: function [list [block!] separator [string!]][
	rejoin next collect [
		foreach value list [
			keep separator
			keep value
		]
	]
]

print join-list ["tea" "milk" "bread"] ", "
}
			task {Print the same list with one value per line. The separator is `"^^/"`: in a text, `^^/` starts a new line.}
	]

	lesson "Conditions" "else if, switch, and, or, not" [
		step "else if"
			in "JavaScript" {if (age < 12) price = 5;
else if (age < 18) price = 8;
else price = 12;}
			{`case` takes tests and blocks. It evaluates the block of the first test that succeeds:}
			try {age: 15}
			try {price: case [
	age < 12 [5]
	age < 18 [8]
	true     [12]
]}
			{Like everything in Red, it returns a value.}

		step "switch"
			in "JavaScript" {switch (day) {
  case "sat":
  case "sun": plan = "rest"; break;
  default: plan = "work";
}}
			{There is no `break` to forget: a block ends by itself. Several values can share the same block.}
			try {day: "sun"}
			try {switch day [
	"sat" "sun" [print "Rest"]
	"fri"       [print "Nearly there"]
]}
			{The block for all the other values comes last, with the refinement `/default`:}
			try {switch/default 3 [
	1 ["one"]
	2 ["two"]
]["many"]}

		step "And, or, not"
			in "JavaScript" {if (age > 12 && age < 18) ...
if (day === "sat" || day === "sun") ...
if (!(age > 18)) ...}
			{`all` and `any` take a block of tests, and stop as soon as the answer is known:}
			try {age: 15}
			try {if all [age > 12 age < 18] [
	print "Teenager"
]}
			try {day: "sun"}
			try {if any [day = "sat" day = "sun"] [
	print "Week-end"
]}
			{`unless` is "if not":}
			try {unless age > 18 [print "Not an adult"]}
			{There are also `and` and `or`. But they always evaluate both sides, and each test needs its own parentheses.}

		step "Default values"
			in "JavaScript" {const name = input || "Nobody";
const size = options.size ?? 10;}
			{`any` returns the first value that is not `none` or `false`:}
			try {nickname: none}
			try {any [nickname "Nobody"]}
			{Zero and the empty text are true, so there is no need for a second operator:}
			try {any [0 10]}
			{`all` returns its last value, or `none` when a test fails:}
			try {all [3 > 2 "Yes"]}

		step "Comparisons"
			in "JavaScript" {a === b
a !== b
date1.getTime() === date2.getTime()}
			try {3 = 3}
			try {3 <> 4}
			{The same operators work for the types that have an order:}
			try {25-Dec-2026 > 1-Jan-2026}
			try {"apple" < "banana"}
			try {10:30 < 12:00}
	]

	lesson "Loops" "for, while, break and continue" [
		step "Count"
			in "JavaScript" {for (let i = 1; i <= 3; i++) {
  console.log(i);
}}
			try {repeat i 3 [print i]}
			{You don't need the number? `loop` is enough:}
			try {loop 3 [print "Red"]}
			{Another start or another step is a simple calculation:}
			try {repeat i 5 [print i * 10]}

		step "While"
			in "JavaScript" {while (n > 1) {
  n = n / 2;
  console.log(n);
}}
			{The condition is also a block, because it is evaluated each time:}
			try {n: 100}
			try {while [n > 1][
	n: n / 2
	print n
]}
			{`until` replaces `do ... while`. It repeats its block until the last value is true:}
			try {until [
	dice: random 6
	print dice
	dice = 6
]}

		step "With the positions"
			in "JavaScript" {names.forEach((name, i) => {
  console.log(i, name);
});}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {repeat i length? names [
	print [i names/:i]
]}
			{`names/:i` reads the element whose number is in `i`.}
			{`foreach` can also take several values at each turn:}
			try {foreach [name age] ["Nina" 32 "Bob" 45] [
	print [name "is" age]
]}

		step "break and continue"
			in "JavaScript" {for (const n of numbers) {
  if (n < 0) continue;
  if (n > 10) break;
  console.log(n);
}}
			try {foreach n [3 -1 8 25 4] [
	if n < 0 [continue]
	if n > 10 [break]
	print n
]}
			{A loop returns a value too. `break/return` chooses it:}
			try {foreach n [3 -1 8 25 4] [
	if n > 5 [break/return n]
]}

		step "Two loops at once"
			in "JavaScript" {search:
for (const row of grid)
  for (const n of row)
    if (n > 5) break search;}
			{Red has no labels. `throw` leaves everything up to `catch`, with a value:}
			code {Red [Title: "Search"]

grid: [
	[1 4 2]
	[3 8 5]
	[9 7 6]
]

found: catch [
	foreach row grid [
		foreach n row [if n > 5 [throw n]]
	]
	none
]

print ["Found:" found]
}
			task {Search for a number greater than 10. What does the script print?}
	]

	lesson "Functions" "Options, results and local words" [
		step "Local words"
			in "JavaScript" {function countLetters(text, letter) {
  let count = 0;
  ...
  return count;
}}
			{With `func`, a word that receives a value in the function belongs to the whole program. With `function`, it stays
				inside:}
			code {Red [Title: "Local words"]

count-letters: function [text letter][
	total: 0
	foreach char text [
		if char = letter [total: total + 1]
	]
	total
]

print count-letters "banana" #"a"
}
			try {value? 'total}
			task {Write `func` instead of `function`, run the script again, then ask the same question.}

		step "Optional arguments"
			in "JavaScript" {function greet(name, times = 1) ...
greet("Nina")
greet("Bob", 3)}
			{A function always takes the same number of arguments. What is optional follows a *refinement*, a name that starts
				with a slash:}
			code {Red [Title: "Options"]

greet: func [name /times count [integer!]][
	loop any [count 1] [
		print ["Hello" name]
	]
]

greet "Nina"
greet/times "Bob" 3
}
			{Without the refinement, `count` is `none`, and `any` gives the default value.}

		step "Many arguments"
			in "JavaScript" {const mean = (...numbers) => ...
mean(12, 15, 9)}
			{A block holds as many values as you like:}
			try {mean: func [numbers [block!]][
	(sum numbers) / length? numbers
]}
			try {mean [12 15 9]}
			{The values of a block are not evaluated before you ask for it with `reduce`:}
			try {mean [6 + 6 15 9]}
			try {mean reduce [6 + 6 15 9]}

		step "Several results"
			in "JavaScript" {const limits = list =>
  [Math.min(...list), Math.max(...list)];
const [low, high] = limits([8, 3, 12]);}
			code {Red [Title: "Several results"]

find-limits: function [numbers [block!]][
	sorted: sort copy numbers
	reduce [first sorted last sorted]
]

set [low high] find-limits [8 3 12 5]
print ["From" low "to" high]
}
			{`reduce` makes a block with the results, and `set` gives them to words.}

		step "Return early"
			in "JavaScript" {function describe(n) {
  if (n < 0) return "negative";
  return "positive";
}}
			{The last value is the result, so `return` only serves to leave early:}
			try {describe: func [n [number!]][
	if n < 0 [return "negative"]
	"positive"
]}
			try {describe -5}
			{`exit` leaves without any result.}
	]

	lesson "Functions as values" "Callbacks, closures and recursion" [
		step "Callbacks"
			in "JavaScript" {const twice = (f, n) => f(f(n));
twice(triple, 2)    // 18}
			{A word calls its function. With a colon *before* the word, you get the function itself:}
			try {triple: func [n][n * 3]}
			try {triple 2}
			try {:triple}
			try {twice: func [f [function!] n][f f n]}
			try {twice :triple 2}

		step "Without a name"
			in "JavaScript" {names.sort((a, b) =>
  a.length - b.length);}
			{A function needs no name. This one tells `sort` whether `a` comes before `b`:}
			try {sort/compare ["Nina" "Bob" "Alexander"]
	func [a b][(length? a) < length? b]}
			{In many cases, a block replaces the callback. This is what `foreach` and the actions of a window do.}

		step "Closures"
			in "JavaScript" {const makeCounter = () => {
  let count = 0;
  return () => ++count;
};}
			{An object holds the state, and each call makes a new one:}
			code {Red [Title: "Counters"]

make-counter: func [][
	object [
		count: 0
		add-one: func [][count: count + 1]
	]
]

visits: make-counter
clicks: make-counter

loop 3 [visits/add-one]
clicks/add-one

print ["Visits:" visits/count]
print ["Clicks:" clicks/count]
}

		step "Functions that write functions"
			in "JavaScript" {const adder = n => x => x + n;
const addFive = adder(5);}
			{The body of a function is a block. So `compose` can write the value of `n` in it:}
			try {make-adder: func [n][
	func [x] compose [x + (n)]
]}
			try {add-five: make-adder 5}
			try {add-five 10}
			{Look at the function that you got:}
			try {:add-five}

		step "Recursion"
			in "JavaScript" {const factorial = n =>
  n < 2 ? 1 : n * factorial(n - 1);}
			try {factorial: func [n [integer!]][
	either n < 2 [1][n * factorial n - 1]
]}
			try {factorial 10}
			{The argument of `factorial` is `n - 1`: a function takes the operators that follow it.}
	]

	lesson "Arrays" "Add, remove, cut, sort and unpack" [
		step "Add and remove"
			in "JavaScript" {list.push("tea");
list.pop();
list.unshift("milk");
list.shift();}
			try {list: ["bread" "jam"]}
			try {append list "tea"}
			try {take/last list}
			{`insert` returns the place after the new value. The list itself has changed:}
			try {insert list "milk"}
			try {list}
			try {take list}

		step "Read and write"
			in "JavaScript" {list[0] = "cake";
list.at(-1)
list[i]
list[50]          // undefined}
			try {list: ["bread" "jam" "tea"]}
			try {list/1: "cake"}
			try {last list}
			{A colon reads the number in a word:}
			try {i: 2}
			try {list/:i}
			{A place that does not exist gives `none`:}
			try {list/50}

		step "Cut and join"
			in "JavaScript" {letters.slice(1, 3)
letters.splice(1, 2)
a.concat(b)}
			{Go to a place with `at`, then copy or remove a part:}
			try {letters: [a b c d e]}
			try {copy/part at letters 2 2}
			try {remove/part at letters 2 2}
			try {letters}
			{`append` adds the values of a block. With `/only`, it adds the block itself:}
			try {append [1 2] [3 4]}
			try {append/only [1 2] [3 4]}

		step "Search and sort"
			in "JavaScript" {prices.includes(30)
prices.sort((a, b) => a - b)
prices.toSorted((a, b) => b - a)}
			try {prices: [12 5 30 8]}
			try {if find prices 30 [print "Found"]}
			{Numbers are sorted as numbers. `sort` changes the list, so copy it to keep the first one:}
			try {sort copy prices}
			try {sort/reverse copy prices}
			try {prices}

		step "Unpack"
			in "JavaScript" {const [x, y] = [10, 20];
const [first, ...others] = list;}
			try {set [x y] [10 20]}
			try {print [x y]}
			{`next` is the same list, seen from its second value:}
			try {list: ["bread" "jam" "tea"]}
			try {first list}
			try {next list}
	]

	lesson "map, filter, reduce" "One function for all of them" [
		step "map and filter"
			in "JavaScript" {prices.map(p => p * 2)
prices.filter(p => p > 10)}
			{`collect` returns a block with all the values that `keep` receives:}
			try {prices: [12 5 30 8]}
			try {collect [
	foreach p prices [keep p * 2]
]}
			try {collect [
	foreach p prices [if p > 10 [keep p]]
]}

		step "Both at once"
			in "JavaScript" {prices
  .filter(p => p > 10)
  .map(p => p * 2)}
			{A chain of calls becomes one loop. Nothing is copied on the way:}
			try {prices: [12 5 30 8]}
			try {collect [
	foreach p prices [
		if p > 10 [keep p * 2]
	]
]}
			{To take values out of the list itself, there is `remove-each`:}
			try {remove-each p prices [p < 10]}
			try {prices}

		step "reduce"
			in "JavaScript" {prices.reduce((a, b) => a + b, 0)}
			{The usual ones have a name:}
			try {sum [12 5 30 8]}
			try {average [12 5 30 8]}
			{For the others, a loop says what it does:}
			try {product: 1}
			try {foreach n [2 3 4] [
	product: product * n
]}
			{Take care: `reduce` also exists in Red, but it evaluates the values of a block.}
			try {reduce [1 + 1 2 * 3]}

		step "find and some"
			in "JavaScript" {prices.find(p => p > 10)
prices.some(p => p > 20)}
			{Stop at the first value that suits you:}
			try {prices: [12 5 30 8]}
			try {foreach p prices [
	if p > 10 [break/return p]
]}
			{If no value suits you, the result is `none`:}
			try {foreach p prices [
	if p > 90 [break/return p]
]}

		step "Your own one"
			in "JavaScript" {Array.prototype.myMap = ...}
			{There is no method to add to a prototype. A new function works at once for all the lists:}
			code {Red [Title: "Change each value"]

change-each: function [
	"Returns the results of a function for each value"
	list [block!]
	rule [function!]
][
	collect [
		foreach value list [keep rule value]
	]
]

probe change-each [1 2 3] func [n][n * n]
probe change-each ["Red" "is"] func [w][uppercase w]
}
			task {Use it to get the length of each word: `func [w][length? w]`.}
	]

	lesson "Objects, Map and Set" "Keys, values, copies and sets" [
		step "Keys and values"
			in "JavaScript" {Object.keys(user)
Object.values(user)
"age" in user
delete user.age;}
			try {user: #[name: "Nina" age: 32]}
			try {keys-of user}
			try {values-of user}
			try {if find user 'age [print user/age]}
			try {remove/key user 'age}
			{A key that does not exist gives `none`:}
			try {user/age}

		step "Loop"
			in "JavaScript" {for (const [k, v] of Object.entries(user))
  console.log(k, v);}
			try {user: #[name: "Nina" age: 32]}
			try {foreach [key value] user [
	print [key "is" value]
]}
			{A key can come from a word, as in `user[key]`:}
			try {key: 'name}
			try {user/:key}

		step "Map"
			in "JavaScript" {const ages = new Map([["Nina", 32]]);
ages.set("Bob", 45);
ages.get("Bob")
ages.size}
			{The same type accepts texts, numbers or dates as keys:}
			try {ages: #["Nina" 32]}
			try {put ages "Bob" 45}
			try {select ages "Bob"}
			try {length? ages}
			{This makes it easy to count things:}
			code {Red [Title: "Count words"]

words: split "red is small and red is fast" " "
counts: make map! 10

foreach word words [
	counts/:word: 1 + any [counts/:word 0]
]

probe counts
}

		step "Copies"
			in "JavaScript" {const twin = { ...user, age: 33 };
structuredClone(user)}
			{`copy` makes a new map, and `extend` adds several values at once:}
			try {user: #[name: "Nina" age: 32]}
			try {twin: extend copy user [age: 33]}
			try {user/age}
			{`copy/deep` also copies the blocks that are inside:}
			try {user: #[name: "Nina" tags: ["a"]]}
			try {twin: copy/deep user}
			try {append twin/tags "b"}
			try {user/tags}

		step "Set"
			in "JavaScript" {new Set([3, 1, 3, 2, 1])
a.union(b)
a.intersection(b)}
			{There is no type for the sets. A few functions treat a list as a set:}
			try {unique [3 1 3 2 1]}
			try {union [1 2 3] [2 3 4]}
			try {intersect [1 2 3] [2 3 4]}
			try {exclude [1 2 3] [2]}
			{They also work for texts:}
			try {unique "banana"}
	]

	lesson "Classes" "Constructors, inheritance and private values" [
		step "Constructor"
			in "JavaScript" {class Account {
  constructor(owner) {
    this.owner = owner;
    this.balance = 0;
  }
  deposit(n) { this.balance += n; }
}}
			{An object is the model of the others. A function that makes them is the constructor:}
			code {Red [Title: "Accounts"]

account!: object [
	owner: none
	balance: $0
	deposit: func [amount [money!]][
		balance: balance + amount
	]
]

make-account: func [name [string!]][
	make account! [owner: name]
]

nina: make-account "Nina"
bob: make-account "Bob"

nina/deposit $50
print [nina/owner nina/balance]
print [bob/owner bob/balance]
}

		step "extends and super"
			in "JavaScript" {class Dog extends Animal {
  speak() {
    super.speak();
    console.log("Woof!");
  }
}}
			{`make` copies the model, then evaluates the block, which can add or replace anything. To use the function of the
				model, keep it under another name:}
			code {Red [Title: "Animals"]

animal: object [
	name: "?"
	speak: func [][print ["I am" name]]
]

dog: make animal [
	name: "Rex"
	introduce: :speak
	speak: func [][
		introduce
		print "Woof!"
	]
]

dog/speak
}

		step "Getters"
			in "JavaScript" {class Room {
  get area() { return this.w * this.h; }
}}
			{In a *reactor*, a field can depend on others. It is calculated when they change, not each time you read it:}
			try {room: make reactor! [
	w: 4
	h: 3
	relate area: [w * h]
]}
			try {room/w: 10}
			try {room/area}

		step "Private values"
			in "JavaScript" {class Counter {
  #count = 0;
  next() { return ++this.#count; }
}}
			{An object hides nothing. But a `context` without a name keeps its words for itself. Only `set` gives something to
				the rest of the program:}
			code {Red [Title: "Private words"]

context [
	last-ticket: 0
	set 'take-ticket func [][
		last-ticket: last-ticket + 1
	]
]

print take-ticket
print take-ticket
}
			try {take-ticket}
			try {value? 'last-ticket}
	]

	lesson "Errors" "try, catch, finally and throw" [
		step "Catch an error"
			in "JavaScript" {try {
  risky();
} catch (error) {
  console.log(error.message);
}}
			{`try` returns the result of its block. If there is an error, this result is the error itself, a value like the
				others:}
			code {Red [Title: "Errors"]

answer: try [100 / 0]

either error? answer [
	print ["It failed:" answer/id]
][
	print ["It worked:" answer]
]

print "The script continues"
}
			{So there is no `finally`: the code that follows is always evaluated.}
			task {Divide by 4 instead of 0, and run the script again.}

		step "Ignore an error"
			in "JavaScript" {let notes = "Empty";
try { notes = read(file); } catch {}}
			{`attempt` returns `none` instead of an error, and `any` gives another value:}
			try {read %nothing.txt}
			try {attempt [read %nothing.txt]}
			try {any [attempt [read %nothing.txt] "Empty"]}

		step "Make an error"
			in "JavaScript" {if (price > money)
  throw new Error("Not enough money");}
			{An error is a value that `make` creates, and `do` triggers it:}
			code {Red [Title: "Your own errors"]

pay: func [price [money!] money [money!]][
	if price > money [
		do make error! "Not enough money"
	]
	money - price
]

print pay $20 $50

answer: try [pay $80 $50]
if error? answer [print ["Refused:" answer/arg1]]
}
			{In the console, an error stops the line, and the message shows the call that failed:}
			try {pay $80 $50}
			try {pay "80" $50}
			{You did not write anything for the second one: Red checks the types of the arguments.}
	]

	lesson "Dates and timers" "Values for the time, and actions that repeat" [
		step "A date is a value"
			in "JavaScript" {const day = new Date(2026, 11, 25);
day.getMonth()      // 11
day.getDay()        // 5}
			try {day: 25-Dec-2026}
			try {day/month}
			try {day/weekday}
			{The months start with 1, and the week with Monday.}
			try {pick system/locale/months day/month}
			try {pick system/locale/days day/weekday}
			try {now}

		step "Calculate"
			in "JavaScript" {day.setDate(day.getDate() + 10);
Math.round((a - b) / 86400000)}
			{A number of days is a number:}
			try {day: 25-Dec-2026}
			try {day + 10}
			try {day - 1-Jan-2026}
			{Each part can change. If a month is too great, the year follows:}
			try {day/month: day/month + 1}
			try {day}
			{Between two hours, use `difference`:}
			try {difference 25-Dec-2026/18:00
	24-Dec-2026/9:30}

		step "Show a date"
			in "JavaScript" {day.toLocaleDateString("en-GB")}
			{Take the parts that you need:}
			try {day: 25-Dec-2026}
			try {rejoin [day/day "/" day/month "/" day/year]}
			try {print [
	pick system/locale/days day/weekday
	day/day
	pick system/locale/months day/month
]}

		step "setInterval"
			in "JavaScript" {setInterval(() => {
  clock.textContent = elapsed();
}, 1000);}
			{Any element of a window can have a `rate`, in times per second or as a duration. Its `on-time` action is called at
				this rate:}
			code {Red [Title: "Stopwatch" Needs: View]

start: now/time

view [
	title "Stopwatch"
	below
	text 160 center font-size 24 "0:00:00" rate 0:00:01
		on-time [face/text: form now/time - start]
	button 160 "Restart" [start: now/time]
]
}

		step "setTimeout"
			in "JavaScript" {setTimeout(() => close(), 3000);}
			{Set the rate to `none` in the action, and it happens only once:}
			code {Red [Title: "Tea" Needs: View]

view [
	title "Tea"
	below
	text 200 center font-size 16 "Please wait..."
		rate 0:00:03 on-time [
			face/rate: none
			face/text: "Your tea is ready"
		]
]
}
			{In a script without a window, `wait` is enough. The rest stays alive in the meantime:}
			try {wait 2 print "Two seconds later"}
	]

	lesson "Files and JSON" "Keep data, read it, exchange it" [
		step "localStorage"
			in "JavaScript" {localStorage.setItem("todo",
  JSON.stringify(list));
JSON.parse(localStorage.getItem("todo"))}
			#either config/OS = 'Web [
				{Red writes files. In this page, your browser keeps them. `save` writes any value, and `load` reads it back:}
			][
				{Red writes files. `save` writes any value, and `load` reads it back:}
			]
			try {save %todo.txt ["Learn Red" 25-Dec-2026]}
			try {load %todo.txt}
			{The file contains what you would type, so the date is still a date:}
			try {print read %todo.txt}

		step "Texts"
			in "Node" {fs.writeFileSync("notes.txt", text);
fs.appendFileSync("notes.txt", more);
fs.readFileSync("notes.txt", "utf8")}
			{`%` starts the name of a file:}
			try {write %notes.txt "Learn Red^^/"}
			try {write/append %notes.txt "Draw a cat^^/"}
			try {read %notes.txt}
			try {foreach line read/lines %notes.txt [
	print ["-" line]
]}

		step "Files and folders"
			in "Node" {fs.existsSync("notes.txt")
fs.readdirSync(".")
fs.unlinkSync("notes.txt")}
			try {write %draft.txt "Nothing yet"}
			try {exists? %draft.txt}
			try {size? %draft.txt}
			{A folder ends with a slash. `read` gives its contents:}
			try {read %./}
			try {delete %draft.txt}
			try {exists? %draft.txt}

		step "JSON"
			in "JavaScript" {JSON.stringify(user, null, 2)
JSON.parse(text)}
			try {user: #[name: "Nina" tags: ["a" "b"]]}
			try {print to-json/pretty user "  "}
			{The name of the file is enough to choose the format:}
			try {save %user.json user}
			try {print read %user.json}
			try {load %user.json}
	]

	lesson "Regular expressions" "The same patterns, in words" [
		step "test"
			in "JavaScript" {/^^\d{4}-\d\d$/.test("2026-12")}
			{A `charset` is a set of characters, like `\d` or `[a-z]`. A rule for `parse` is a block, with numbers for the
				repetitions:}
			try {digit: charset "0123456789"}
			try {parse "2026-12" [4 digit "-" 2 digit]}
			try {parse "2026-1" [4 digit "-" 2 digit]}
			{The rule must describe the whole text, as with `^^` and `$`. For the rest, add `to end`:}
			try {parse "2026-12-25" [4 digit to end]}

		step "Repetitions and choices"
			in "JavaScript" {/^^(\+\d+ )?\d+( \d+)*$/}
			{`opt`, `any` and `some` replace `?`, `*` and `+`. The bar is the same, and rules can use other rules:}
			code {Red [Title: "Phone numbers"]

digit:   charset "0123456789"
country: ["+" some digit " "]
number:  [some digit any [" " some digit]]

foreach phone ["+47 555 12" "555 12 34" "call me"] [
	either parse phone [opt country number] [
		print [phone "is a phone number"]
	][
		print [phone "is not"]
	]
]
}
			{Each part has a name, and nothing needs a backslash.}

		step "Groups"
			in "JavaScript" {const [, name, host] =
  text.match(/(.+)@(.+)/);}
			{`copy` gives a part of the text to a word:}
			try {parse "nina@example.com" [
	copy name to "@" skip
	copy host to end
]}
			try {print [name "at" host]}
			{`to` goes to a place. `skip` jumps over one character.}

		step "matchAll and replace"
			in "JavaScript" {text.match(/\d+/g)
text.replace(/\d+/g, "many")}
			{Look at each place of the text. If the rule fails there, `skip` goes to the next one:}
			try {digit: charset "0123456789"}
			try {phrase: "10 cats and 3 dogs"}
			try {parse phrase [collect any [
	keep copy n some digit | skip
]]}
			try {parse phrase [
	any [change some digit "many" | skip]
]}
			try {phrase}
			{The tour goes further: some code inside the rules, and rules for blocks.}
	]

	lesson "Pages and events" "Elements, clicks, keys and styles" [
		step "Find and change an element"
			in "HTML and JavaScript" {<p id="message">Hello</p>
document.querySelector("#message")
  .textContent = "Goodbye";}
			{In a window, a name before an element replaces its `id`. The element is an object, with fields to change:}
			code {Red [Title: "Elements" Needs: View]

view [
	title "Elements"
	below
	message: text 200 center font-size 16 "Hello"
	button 200 "Change the text" [
		message/text: "Goodbye"
		message/color: gold
	]
]
}
			{While the window is open, the console can do the same:}
			try {message/text: "From the console"}
			try {message/visible?: no}
			try {message/visible?: yes}

		step "Events"
			in "JavaScript" {box.addEventListener("mousemove", e => {
  label.textContent = e.offsetX;
});}
			{The block after an element is its main action. The others have a name, and use `event`:}
			code {Red [Title: "Events" Needs: View]

view [
	title "Events"
	below
	place: text 240 "Move the mouse, click, type"
	base 240x120 sky all-over focus
		on-over [place/text: form to pair! event/offset]
		on-down [face/color: random 255.255.255]
		on-key [place/text: mold event/key]
]
}

		step "Create elements"
			in "JavaScript" {for (const name of names) {
  let b = document.createElement("button");
  b.textContent = name;
  document.body.append(b);
}}
			{The description of a window is a block, so `collect` can build it:}
			code {Red [Title: "Buttons" Needs: View]

names: ["Nina" "Bob" "Zoe"]

view collect [
	keep [title "Buttons"]
	foreach name names [
		keep 'button
		keep name
		keep [[print ["Hello" face/text]]]
	]
]
}
			task {Add your name to the list. Then write `keep 'below` before the loop.}

		step "Styles"
			in "CSS" {.badge {
  background: crimson;
  color: white;
  text-align: center;
}}
			{`style` gives a name to an element with its settings. Use it as many times as you like:}
			code {Red [Title: "Styles" Needs: View]

view [
	title "Styles"
	backdrop white
	style badge: text 90x28 center middle crimson
		font-color white font-size 11
	badge "New"
	badge "Free"
	badge "Sold out" 100.100.110
]
}
			{The color of the last one replaces the one of its style.}
	]

	lesson "Modules" "Several files, names and packages" [
		step "import"
			in "JavaScript" {// tools.js
export const double = n => n * 2;
// main.js
import { double } from "./tools.js";}
			{A Red file has a header, and `do` evaluates it. All the words that it defines are then yours:}
			try {write %tools.red {
	Red []
	double: func [n][n * 2]
}}
			try {do %tools.red}
			try {double 21}

		step "import * as"
			in "JavaScript" {import * as tools from "./tools.js";
tools.double(21)}
			{Put the words of a file in a `context`, and they have a common name:}
			code {Red [Title: "Tools"]

shapes: context [
	unit: "cm2"
	measure-square: func [side][
		print [side * side unit]
	]
	measure-circle: func [radius][
		print [round pi * radius * radius unit]
	]
]

shapes/measure-square 4
shapes/measure-circle 4
}
			{There is nothing to export: a path reads any word of the context.}
			try {shapes/unit: "m2"}
			try {shapes/measure-square 10}

		step "npm install"
			in "package.json" {"dependencies": {
  "dayjs": "...",
  "decimal.js": "...",
  "react": "..."
}}
			{Dates, exact prices, windows, drawings, reactions, JSON, CSV, images: all this is in Red itself, in one small file.
				Ask for the list of the functions with a part of their name:}
			try {? json}
			try {? csv}
			{So the scripts of Try Red have no dependency at all.}
	]

	lesson "What you gain" "Windows, reactions and texts, with nothing to install" [
		step "A page in a block"
			in "HTML and JavaScript" {<p id="total">0</p>
<button onclick="addOne()">Add one</button>}
			{There is no page, no style sheet and no bundler. One block describes the window, its look and its actions:}
			code {Red [Title: "Counter" Needs: View]

count: 0

view [
	title "Counter"
	below
	total: text 160 center font-size 30 "0"
	button 160 "Add one" [
		count: count + 1
		total/text: form count
	]
]
}
			task {Add a button "Zero", then write `backdrop pink` after the title of the window.}

		step "States without a framework"
			in "JavaScript" {const [value, setValue] = useState(20)}
			{No state to declare, no effect, no list of dependencies. A rule finds its sources by itself:}
			code {Red [Title: "Temperature" Needs: View]

view [
	title "Temperature"
	below
	celsius: slider 280 20%
	text 280 center font-size 20 react [
		degrees: to integer! 100 * celsius/data
		face/text: rejoin [
			degrees " °C is " degrees * 9 / 5 + 32 " °F"
		]
	]
]
}
			{The slider can also move by itself. The text follows:}
			try {celsius/data: 37%}

		step "Rules instead of regular expressions"
			{`parse` compares a text with a rule that you can read, and that can contain some code. Here is the reader of a
				web address:}
			code {Red [Title: "Query"]

query: "name=Nina&town=Oslo&year=2026"
data:  make map! 10

parse query [
	some [
		copy key to "=" skip
		copy value [to "&" | to end]
		(put data to word! key value)
		opt skip
	]
]

probe data
}
			try {data/town}
			{The tour has a whole chapter about `parse`, which also reads blocks.}

		step "Data without conversions"
			{A text of JSON has six types of values. A text of Red has fifty: dates, prices, colors, files, addresses...}
			try {bill: load "paid $19.95 day 25-Dec-2026"}
			try {bill/day + 30}
			{And JSON is still there when you need it:}
			try {data: load-json {{"tags": ["a", "b"]}}}
			try {data/tags/2}
			try {to-json #[town: "Oslo" size: [1 2]]}

		step "Nothing to wait for"
			in "JavaScript" {const answer = await fetch(url)
const data = await answer.json()}
			#either config/OS = 'Web [
				{`load` asks for the address, waits for the answer, and makes values from it. Meanwhile, the page stays alive.}
			][
				{`load` asks for the address, waits for the answer, and makes values from it.}
			]
			try {data: load
	https://api.github.com/repos/red/red}
			try {data/description}
			try {data/stargazers_count}
			{You are ready for the tour. Its first chapter will be easy, and the second one starts with the heart of Red:
				code is data.}
	]
]
