Red [
	Title: "Lessons for those who know Python"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]

[
	chapter python "From Python to Red" "What you know, said in Red"

	lesson "Familiar ground" "Values, blocks, functions, lists and dictionaries" [
		step "Names and values"
			in "Python" {name = "Nina"
price = 12.5
print(f"{name} pays {price}")}
			try {name: "Nina"}
			try {price: 12.5}
			try {print [name "pays" price]}
			{A colon after a word gives it a value. `print` takes a block, and puts a space between the values.}
			{A semicolon starts a comment. A name can contain a dash, so put spaces around the operators:}
			try {last-price: price - 2}

		step "Brackets instead of indentation"
			in "Python" {if hour < 12:
    print("Good morning")
else:
    print("Good evening")}
			{Brackets mark the blocks, so the indentation is free. `either` takes two blocks, the second one for `else`:}
			try {hour: 9}
			try {either hour < 12 [
	print "Good morning"
][
	print "Good evening"
]}
			{Without `else`, write `if`:}
			try {if hour < 12 [print "Good morning"]}
			{Both return a value:}
			try {print either hour < 12 ["AM"]["PM"]}

		step "Functions"
			in "Python" {def surface(w, h):
    "Surface of a room"
    return w * h}
			try {surface: func [
	"Surface of a room"
	w [number!]
	h [number!]
][
	w * h
]}
			try {surface 4 3}
			{A call needs no parentheses and no commas. The last value is the result. The types are optional, but Red checks
				them at each call:}
			try {surface 4 "3"}
			{The help knows your functions too:}
			try {? surface}

		step "Lists"
			in "Python" {names = ["Nina", "Bob"]
names.append("Zoe")
names[0]}
			try {names: ["Nina" "Bob"]}
			try {append names "Zoe"}
			{The first element has the number 1:}
			try {names/1}
			{The methods of Python are functions, which work for lists and for texts:}
			try {length? names}
			try {sort names}
			try {find names "Nina"}
			try {foreach name names [print name]}

		step "Dictionaries"
			in "Python" {user = {"name": "Nina", "age": 32}
user["age"] += 1}
			try {user: #[name: "Nina" age: 32]}
			try {user/age: user/age + 1}
			try {user/town: "Oslo"}
			{This type is called a *map*. A path reads or changes its values, and `foreach` can take two words:}
			try {foreach [key value] user [
	print [key "is" value]
]}
	]

	lesson "What will surprise you" "Five differences to know from the start" [
		step "From left to right"
			in "Python" {2 + 3 * 4    # 14}
			try {2 + 3 * 4}
			{No operator has priority over another one: Red reads from left to right.}
			{*It is a huge improvement for programmers*: there are no priorities to remember. Python ranks its
				operators on 18 levels, and you need this table in mind to write a line, then each time you read one.
				In Red, one rule replaces it, for all the operators, even the ones that you create.}
			{Parentheses do the rest:}
			try {2 + (3 * 4)}
			{The argument of a function includes the operators that follow it:}
			try {absolute 3 - 10}
			{So put the call in parentheses when you want to continue after it:}
			try {(absolute 3 - 10) + 1}

		step "True, false and equal"
			in "Python" {if not names:    # empty list}
			{Only `false` and `none` are false. Zero, an empty text and an empty block are true, so ask your question:}
			try {if empty? [] [print "Nothing here"]}
			try {if 0 [print "Zero is true"]}
			{`=` compares the contents of blocks. It ignores the case of the letters, unless you use `==`:}
			try {[1 [2 3]] = [1 [2 3]]}
			try {"Red" = "RED"}
			try {"Red" == "RED"}

		step "The trap that you know"
			in "Python" {def add(item, items=[]):
    items.append(item)
    return items}
			{In Python, this list is made only once, and each call finds the items of the previous ones. In Red, this is true
				for every block and every text written in your code:}
			code {Red [Title: "Literals"]

add-item: func [item /local items][
	items: []
	append items item
]

probe add-item "tea"
probe add-item "milk"
}
			{The brackets of your code *are* the value. They are not an order to make a new one.}
			task {Write `items: copy []` in the function, and run it again. This gives a new block to each call.}

		step "Positions instead of slices"
			in "Python" {letters[2:4]    # a copy}
			{A Red list always comes with a position. `skip` returns the same list, seen from another place:}
			try {letters: [a b c d e]}
			try {place: skip letters 2}
			try {copy/part place 2}
			{Nothing was copied before the last line, so a change is visible from everywhere:}
			try {insert place 'x}
			try {letters}
			{`find` returns a position too, instead of a number:}
			try {find letters 'd}

		step "Objects without classes"
			in "Python" {class User:
    def __init__(self, name):
        self.name = name
    def hello(self):
        print("I am", self.name)}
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
			{There is no `self` to write: in the function, `name` is the field of its object.}
			try {bob/name: "Robert"}
			try {bob/hello}
	]

	lesson "Values and types" "Types, conversions and None" [
		step "The type of a value"
			in "Python" {type(12)                  # <class 'int'>
isinstance(12.5, float)   # True}
			try {type? 12}
			try {type? "Nina"}
			try {type? [1 2]}
			{Each type also has its own question:}
			try {float? 12.5}
			try {string? "Nina"}
			{In Python, dates and paths come from modules, and you build them with a call. In Red you write them directly, and
				each one has its own type:}
			try {type? 25-Dec-2026}
			try {type? 10:30}
			try {type? %photo.png}

		step "Conversions"
			in "Python" {int("42") + 1      # 43
str(42) + "1"      # "421"
int("four")        # ValueError}
			{As in Python, a text does not become a number by itself. You ask for it with `to`:}
			try {"42" + 1}
			try {1 + to integer! "42"}
			try {to string! 42}
			try {to integer! 3.9}
			{`load` reads a text as the console does, and finds the type by itself:}
			try {load "42"}
			try {load "25-Dec-2026"}
			{`attempt` returns `none` instead of an error:}
			try {to integer! "four"}
			try {attempt [to integer! "four"]}

		step "None"
			in "Python" {city = None
if city is None:
    print("No city")}
			{The word is almost the same. It is false in a condition:}
			try {city: none}
			try {unless city [print "No city"]}
			{A word that never received a value is an error, as in Python. `value?` asks the question without one:}
			try {country}
			try {value? 'country}

		step "Several assignments"
			in "Python" {x, y = 10, 20
x, y = y, x
a = b = 0}
			{`set` gives values to several words:}
			try {set [x y] [10 20]}
			{`reduce` evaluates each value of a block. With it, two words can exchange their values:}
			try {set [x y] reduce [y x]}
			try {print [x y]}
			try {a: b: 0}
	]

	lesson "Numbers" "Operators, rounding, prices and chance" [
		step "Operators"
			in "Python" {7 / 2       # 3.5
7 // 2      # 3
2 ** 10     # 1024
count += 1}
			try {7 / 2}
			try {to integer! 7 / 2}
			try {2 ** 10}
			{There is no `+=`:}
			try {count: 10}
			try {count: count + 1}

		step "The remainder"
			in "Python" {7 % 2       # 1
-7 % 3      # 2}
			{Take care with these two. In Red, `//` is not a division: it gives the remainder, as `%` does in Python. And `%`
				keeps the sign of the number:}
			try {7 // 2}
			try {-7 // 3}
			try {-7 % 3}
			{Often, a question says it better:}
			try {even? 10}
			try {odd? 10}

		step "Integers and floats"
			in "Python" {6 / 2              # 3.0
0.1 + 0.2 == 0.3   # False
2 ** 40            # 1099511627776}
			{An exact division gives an integer:}
			try {6 / 2}
			{An integer of Red has 32 bits. When the result is greater, it becomes a float:}
			try {2 ** 40}
			{A float is not always exact. `=` accepts this, `==` does not:}
			try {0.1 + 0.2 = 0.3}
			try {0.1 + 0.2 == 0.3}

		step "round, max and math"
			in "Python" {round(3.14159, 2)    # 3.14
max(3, 8, 5)         # 8
math.floor(3.7)      # 3
math.sqrt(16)        # 4.0
abs(-5)              # 5}
			{`round/to` takes the step that you want, instead of a number of digits:}
			try {round/to 3.14159 0.01}
			try {round/to 17 5}
			try {round/floor 3.7}
			{`max` compares two values. For a list, sort it and take the last one:}
			try {max 3 8}
			try {last sort [3 8 5]}
			{The mathematics need no module:}
			try {square-root 16}
			try {absolute -5}
			try {pi}

		step "Decimal"
			in "Python" {from decimal import Decimal
Decimal("0.10") + Decimal("0.20")}
			{The type `money!` is made for prices. It counts exactly:}
			try {$0.10 + $0.20}
			try {$10 / 3}
			{Percents are numbers too:}
			try {$80 * 15%}

		step "random"
			in "Python" {random.randint(1, 6)
random.choice(names)
random.shuffle(names)
random.seed(42)}
			try {random 6}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {random/only names}
			try {random names}
			{Red gives the same series each time it starts, which helps to find mistakes. For a real surprise, start from the
				time:}
			try {random/seed now/time/precise}
			task {Throw two dice and print their sum: `print (random 6) + random 6`.}
	]

	lesson "Strings" "Slices, methods, join and formats" [
		step "Indexes and slices"
			in "Python" {phrase = "Learn Red"
phrase[0]       # 'L'
phrase[-1]      # 'd'
phrase[:5]      # 'Learn'
phrase[6:]      # 'Red'}
			try {phrase: "Learn Red"}
			try {phrase/1}
			try {last phrase}
			try {copy/part phrase 5}
			try {copy skip phrase 6}
			{No need to count: `copy/part` also accepts a place, and `find/tail` gives the place after what it found.}
			try {copy/part phrase find phrase " "}
			try {find/tail phrase " "}

		step "Search"
			in "Python" {"Red" in phrase            # True
phrase.find("Red")         # 6
phrase.startswith("Learn")}
			{`find` replaces the three. It returns the text from the place that it found, or `none`:}
			try {phrase: "Learn Red"}
			try {find phrase "Red"}
			try {find phrase "Java"}
			try {if find phrase "Red" [print "Found"]}
			try {index? find phrase "Red"}
			try {find/match phrase "Learn"}

		step "Change"
			in "Python" {phrase.upper()
phrase.replace("Red", "to draw")
"  Red ".strip()
phrase[::-1]
"-" * 20}
			{In Python, a text never changes. In Red, it does. Make a copy when you want to keep the first one:}
			try {phrase: "Learn Red"}
			try {uppercase copy phrase}
			try {replace copy phrase "Red" "to draw"}
			try {trim "  Red "}
			try {reverse copy phrase}
			try {phrase}
			try {append phrase " today"}
			try {phrase}
			{`append/dup` repeats:}
			try {append/dup "" "-" 20}

		step "split and join"
			in "Python" {"tea,milk".split(",")
", ".join(["tea", "milk"])}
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

		step "Formats"
			in "Python" {f"{price:.2f}"
f"{name:<10}{age:>4}"
f"{7:03d}"}
			{A few functions replace the codes of the format:}
			try {round/to 3.14159 0.01}
			try {rejoin [pad "Nina" 10 pad/left 32 4]}
			try {pad/left/with 7 3 #"0"}
			{A price already has its two decimals:}
			try {print ["Total:" $7.5]}
	]

	lesson "Conditions" "elif, and, or, not, in, match" [
		step "elif"
			in "Python" {if age < 12:
    price = 5
elif age < 18:
    price = 8
else:
    price = 12}
			{`case` takes tests and blocks. It evaluates the block of the first test that succeeds, and returns its value:}
			try {age: 15}
			try {price: case [
	age < 12 [5]
	age < 18 [8]
	true     [12]
]}

		step "and, or, not"
			in "Python" {if 12 < age < 18: ...
if day == "sat" or day == "sun": ...
if not age > 18: ...}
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

		step "in"
			in "Python" {if day in ("sat", "sun"):
    print("Week-end")}
			{A value that was found is true, so `find` is enough:}
			try {day: "sun"}
			try {if find ["sat" "sun"] day [
	print "Week-end"
]}
			try {find [a b c] 'b}
			try {find [a b c] 'z}

		step "match"
			in "Python" {match day:
    case "sat" | "sun":
        plan = "Rest"
    case "fri":
        plan = "Nearly there"
    case _:
        plan = "Work"}
			{Several values can share a block, and `/default` takes the last block:}
			try {day: "sun"}
			try {plan: switch/default day [
	"sat" "sun" ["Rest"]
	"fri"       ["Nearly there"]
]["Work"]}

		step "Default values"
			in "Python" {name = nickname or "Nobody"
part = "AM" if hour < 12 else "PM"}
			{`any` returns the first value that is not `none` or `false`:}
			try {nickname: none}
			try {any [nickname "Nobody"]}
			{Zero and the empty text are true, so they are kept:}
			try {any [0 10]}
			{`either` keeps the usual order: the test, then the two values.}
			try {hour: 9}
			try {part: either hour < 12 ["AM"]["PM"]}
	]

	lesson "Loops" "range, enumerate, zip, while" [
		step "range"
			in "Python" {for i in range(1, 4):
    print(i)
for i in range(10, 60, 10):
    print(i)}
			{`repeat` counts from 1, and includes the last number:}
			try {repeat i 3 [print i]}
			{Another start or another step is a simple calculation:}
			try {repeat i 5 [print i * 10]}
			{You don't need the number? `loop` is enough:}
			try {loop 3 [print "Red"]}

		step "enumerate and zip"
			in "Python" {for i, name in enumerate(names, 1): ...
for name, age in zip(names, ages): ...}
			try {names: ["Nina" "Bob"]}
			try {ages: [32 45]}
			try {repeat i length? names [
	print [i names/:i "is" ages/:i]
]}
			{`names/:i` reads the element whose number is in `i`.}
			{With a name and an age side by side in one list, `foreach` takes both:}
			try {foreach [name age] ["Nina" 32 "Bob" 45] [
	print [name "is" age]
]}

		step "while"
			in "Python" {while n > 1:
    n = n / 2
    print(n)}
			{The condition is also a block, because it is evaluated each time:}
			try {n: 100}
			try {while [n > 1][
	n: n / 2
	print n
]}
			{`until` replaces `while True` with a `break` at the end. It repeats its block until the last value is true:}
			try {until [
	dice: random 6
	print dice
	dice = 6
]}

		step "break and continue"
			in "Python" {for n in numbers:
    if n < 0:
        continue
    if n > 10:
        break
    print(n)}
			try {foreach n [3 -1 8 25 4] [
	if n < 0 [continue]
	if n > 10 [break]
	print n
]}

		step "The else of a loop"
			in "Python" {for n in numbers:
    if n > 10:
        print(n)
        break
else:
    print("Nothing")}
			{A loop returns a value, and `break/return` chooses it. Without it, the result is `none` here, and `any` takes the
				next value:}
			code {Red [Title: "Search"]

numbers: [3 8 25 4]

print any [
	foreach n numbers [
		if n > 10 [break/return n]
	]
	"Nothing"
]
}
			task {Search for a number greater than 100.}
	]

	lesson "Functions" "Arguments, defaults and results" [
		step "Local words"
			in "Python" {def count_letters(text, letter):
    total = 0
    ...
    return total}
			{In Python, a name that receives a value in a function is local. In Red, this is true with `function`. With `func`,
				such a word belongs to the whole program:}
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

		step "global"
			in "Python" {def add_point():
    global score
    score += 1}
			{`/extern` lists the words of the program that a `function` changes:}
			try {score: 0}
			try {add-point: function [/extern score][
	score: score + 1
]}
			try {add-point}
			try {score}

		step "Default values"
			in "Python" {def greet(name, times=1): ...
greet("Nina")
greet("Bob", times=3)}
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

		step "Any number of arguments"
			in "Python" {def mean(*numbers):
    return sum(numbers) / len(numbers)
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
			in "Python" {def limits(numbers):
    return min(numbers), max(numbers)
low, high = limits([8, 3, 12])}
			code {Red [Title: "Several results"]

find-limits: function [numbers [block!]][
	sorted: sort copy numbers
	reduce [first sorted last sorted]
]

set [low high] find-limits [8 3 12 5]
print ["From" low "to" high]
}
			{`reduce` makes a block with the results, and `set` gives them to words.}
			{There is no `return` at the end, since the last value is the result. `return` serves to leave early.}
	]

	lesson "Functions as values" "lambda, closures, with and recursion" [
		step "Pass a function"
			in "Python" {def twice(f, n):
    return f(f(n))
twice(triple, 2)    # 18}
			{A word calls its function. With a colon *before* the word, you get the function itself:}
			try {triple: func [n][n * 3]}
			try {triple 2}
			try {:triple}
			try {twice: func [f [function!] n][f f n]}
			try {twice :triple 2}

		step "lambda"
			in "Python" {sorted(names, key=lambda s: len(s))}
			{A function needs no name, and its body can be as long as you like. This one tells `sort` whether `a` comes before
				`b`:}
			try {sort/compare ["Nina" "Bob" "Alexander"]
	func [a b][(length? a) < length? b]}

		step "Closures"
			in "Python" {def make_counter():
    count = 0
    def add_one():
        nonlocal count
        count += 1
    return add_one}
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

		step "with, and decorators"
			in "Python" {with timer():
    work()
@timed
def work(): ...}
			{Both put something before and after some code. In Red, a function can receive the code itself:}
			code {Red [Title: "Timer"]

show-time: function [
	"Evaluates some code, and prints how long it took"
	code [block!]
][
	start: now/time/precise
	result: do code
	print ["Time:" now/time/precise - start]
	result
]

show-time [
	loop 100'000 [2 + 2]
]
}
			{This is how `if` and `foreach` work too, so your own words look like the ones of the language.}

		step "Recursion"
			in "Python" {def factorial(n):
    if n < 2:
        return 1
    return n * factorial(n - 1)}
			try {factorial: func [n [integer!]][
	either n < 2 [1][n * factorial n - 1]
]}
			try {factorial 10}
			{The argument of `factorial` is `n - 1`: a function takes the operators that follow it.}
	]

	lesson "Lists" "Add, remove, slice, sort and copy" [
		step "Add and remove"
			in "Python" {items.append("tea")
items.extend(["milk", "jam"])
items.insert(0, "bread")
items.pop()
items.remove("milk")}
			try {items: ["cake"]}
			try {append items "tea"}
			{A block adds all its values:}
			try {append items ["milk" "jam"]}
			{`insert` returns the place after the new value. The list itself has changed:}
			try {insert items "bread"}
			try {items}
			try {take/last items}
			try {remove find items "milk"}
			try {items}

		step "Read and write"
			in "Python" {items[0] = "cake"
items[-1]
items[i]
items[50]      # IndexError}
			try {items: ["bread" "jam" "tea"]}
			try {items/1: "cake"}
			try {last items}
			{A colon reads the number in a word:}
			try {i: 2}
			try {items/:i}
			{A place that does not exist gives `none`, not an error:}
			try {items/50}

		step "Slices"
			in "Python" {letters[1:3]
letters[::2]
del letters[1:3]}
			{Go to a place with `at`, then copy or remove a part:}
			try {letters: [a b c d e]}
			try {copy/part at letters 2 2}
			try {extract letters 2}
			try {remove/part at letters 2 2}
			try {letters}

		step "Sort and search"
			in "Python" {30 in prices
prices.index(30)      # 2
sorted(prices)
prices.sort(reverse=True)}
			try {prices: [12 5 30 8]}
			try {if find prices 30 [print "Found"]}
			try {index? find prices 30}
			{`sort` changes the list, as the method of Python does. Copy it to keep the first one:}
			try {sort copy prices}
			try {sort/reverse copy prices}

		step "Copies"
			in "Python" {b = a          # the same list
b = a.copy()
a is b
copy.deepcopy(a)}
			{You know this rule already: a list with two names is still one list.}
			try {a: [1 2]}
			try {b: a}
			try {append b 3}
			try {a}
			try {same? a b}
			try {b: copy a}
			try {same? a b}
			{`copy/deep` also copies the lists that are inside.}

		step "Lists of lists"
			in "Python" {grid = [[1, 2], [3, 4]]
grid[1][0]     # 3}
			try {grid: [[1 2] [3 4]]}
			try {grid/2/1}
			try {grid/2/1: 30}
			try {foreach row grid [print row]}
	]

	lesson "Comprehensions" "One function to make any list" [
		step "Transform and filter"
			in "Python" {[p * 2 for p in prices if p > 10]}
			{`collect` returns a block with all the values that `keep` receives:}
			try {prices: [12 5 30 8]}
			try {collect [
	foreach p prices [
		if p > 10 [keep p * 2]
	]
]}
			{To take values out of the list itself, there is `remove-each`:}
			try {remove-each p prices [p < 10]}
			try {prices}

		step "Two loops"
			in "Python" {[x + str(y) for x in "AB" for y in (1, 2)]}
			try {collect [
	foreach x "AB" [
		foreach y [1 2] [keep rejoin [x y]]
	]
]}

		step "Dictionaries"
			in "Python" {{w: len(w) for w in words}}
			{Collect the keys and the values, then convert the list:}
			try {words: ["red" "small" "fast"]}
			try {to map! collect [
	foreach w words [
		keep w
		keep length? w
	]
]}

		step "sum, any and next"
			in "Python" {sum(prices) / len(prices)
any(p > 20 for p in prices)
next(p for p in prices if p > 10)}
			try {prices: [12 5 30 8]}
			try {sum prices}
			try {average prices}
			{Stop at the first value that suits you:}
			try {foreach p prices [
	if p > 20 [break/return p]
]}
			{The result is `none` when there is no such value. So this also answers the question of `any`.}

		step "map"
			in "Python" {list(map(str.upper, words))}
			{Do you miss it? Here it is, in a few lines:}
			code {Red [Title: "Change each value"]

change-each: function [
	"Returns the results of a function for each value"
	rule [function!]
	list [block!]
][
	collect [
		foreach value list [keep rule value]
	]
]

probe change-each func [n][n * n] [1 2 3]
probe change-each func [w][uppercase w] ["Red" "is"]
}
			task {Use it to get the length of each word: `func [w][length? w]`.}
	]

	lesson "Dictionaries" "Keys, values, counts and copies" [
		step "Keys and values"
			in "Python" {user.keys()
"age" in user
user.get("town", "?")
del user["age"]}
			try {user: #[name: "Nina" age: 32]}
			try {keys-of user}
			try {values-of user}
			try {if find user 'age [print user/age]}
			{A key that does not exist gives `none`, never an error. So `any` replaces the second argument of `get`:}
			try {user/town}
			try {any [user/town "?"]}
			try {remove/key user 'age}

		step "Any key"
			in "Python" {ages = {"Nina": 32}
ages["Bob"] = 45
ages[who]}
			{A key can be a text, a number, a date... `put` and `select` accept them all:}
			try {ages: #["Nina" 32]}
			try {put ages "Bob" 45}
			try {select ages "Bob"}
			{In a path, a colon reads the key in a word:}
			try {who: "Nina"}
			try {ages/:who}

		step "Loop"
			in "Python" {for name, age in ages.items():
    print(name, age)
for name in sorted(ages): ...}
			try {ages: #["Nina" 32 "Bob" 45]}
			try {foreach [name age] ages [
	print [name "is" age]
]}
			try {foreach name sort keys-of ages [
	print [name ages/:name]
]}

		step "Counter and defaultdict"
			in "Python" {Counter(words)
groups = defaultdict(list)
groups[word[0]].append(word)}
			{Give a first value to the keys that are not there yet:}
			code {Red [Title: "Counts and groups"]

words: ["red" "blue" "red" "black" "rose"]

counts: make map! 10
groups: make map! 10

foreach word words [
	counts/:word: 1 + any [counts/:word 0]

	letter: first word
	unless groups/:letter [groups/:letter: make block! 4]
	append groups/:letter word
]

probe counts
probe groups
}

		step "Merge and copy"
			in "Python" {twin = user | {"age": 33}
copy.deepcopy(user)}
			{`copy` makes a new map, and `extend` adds several values at once:}
			try {user: #[name: "Nina" age: 32]}
			try {twin: extend copy user [age: 33]}
			try {user/age}
			{`copy/deep` also copies the lists that are inside.}
	]

	lesson "Tuples and sets" "Pairs, colors and lists without doubles" [
		step "Tuples"
			in "Python" {point = (3, 4)
x, y = point
color = (255, 128, 0)}
			{The most usual tuples have their own type. A `pair!` is a position or a size:}
			try {point: 3x4}
			try {point/x}
			try {point + 10x0}
			{A `tuple!` is a color or the number of a version:}
			try {paint: 255.128.0}
			try {paint/2}
			try {paint / 2}
			{For everything else, there are blocks:}
			try {set [name age] ["Nina" 32]}
			try {name}

		step "Sets"
			in "Python" {set([3, 1, 3, 2, 1])
a | b
a & b
a - b
a ^^ b}
			{There is no type for the sets. A few functions treat a list as a set:}
			try {unique [3 1 3 2 1]}
			try {union [1 2 3] [2 3 4]}
			try {intersect [1 2 3] [2 3 4]}
			try {exclude [1 2 3] [2]}
			try {difference [1 2 3] [2 3 4]}
			{They also work for texts:}
			try {unique "banana"}

		step "Sets of characters"
			in "Python" {vowels = set("aeiou")
"e" in vowels
[c for c in phrase if c in vowels]}
			{For the characters, there is a real set:}
			try {vowels: charset "aeiou"}
			try {find vowels #"e"}
			try {collect [
	foreach c "Learn Red" [
		if find vowels c [keep c]
	]
]}
			{The function `parse` uses such sets to describe texts. You will see it with the regular expressions.}
	]

	lesson "Classes" "Constructors, inheritance, properties" [
		step "Constructor"
			in "Python" {class Account:
    def __init__(self, owner):
        self.owner = owner
        self.balance = 0
    def deposit(self, amount):
        self.balance += amount}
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

		step "Inheritance and super()"
			in "Python" {class Dog(Animal):
    def speak(self):
        super().speak()
        print("Woof!")}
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

		step "Look inside"
			in "Python" {vars(user)
hasattr(user, "age")
getattr(user, field)}
			try {user: object [name: "Nina" age: 32]}
			try {words-of user}
			try {values-of user}
			try {if in user 'age [print "It has an age"]}
			try {field: 'name}
			try {user/:field}

		step "@property"
			in "Python" {class Room:
    @property
    def area(self):
        return self.w * self.h}
			{In a *reactor*, a field can depend on others. It is calculated when they change, not each time you read it:}
			try {room: make reactor! [
	w: 4
	h: 3
	relate area: [w * h]
]}
			try {room/w: 10}
			try {room/area}

		step "Private names"
			in "Python" {class Counter:
    def __init__(self):
        self._count = 0  # don't touch}
			{An object hides nothing either. But a `context` without a name keeps its words for itself. Only `set` gives
				something to the rest of the program:}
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

	lesson "Exceptions" "try, except, finally and raise" [
		step "try and except"
			in "Python" {try:
    answer = 100 / 0
except ZeroDivisionError as error:
    print("It failed:", error)
finally:
    print("The script continues")}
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
			{There is no `finally`: the code that follows is always evaluated.}
			task {Divide by 4 instead of 0, and run the script again.}

		step "Several kinds"
			in "Python" {except ZeroDivisionError: ...
except NameError: ...}
			{The field `id` of an error tells its kind, so `switch` can choose the answer:}
			code {Red [Title: "Kinds of errors"]

explain: function [code [block!]][
	answer: try code
	either error? answer [
		switch/default answer/id [
			zero-divide ["You cannot divide by zero"]
			no-value    ["A word has no value"]
		][
			form answer
		]
	][
		answer
	]
]

print explain [100 / 4]
print explain [100 / 0]
print explain [100 / parts]
}

		step "Ignore an error"
			in "Python" {try:
    text = open("nothing.txt").read()
except OSError:
    text = "Empty"}
			{`attempt` returns `none` instead of an error, and `any` gives another value:}
			try {read %nothing.txt}
			try {attempt [read %nothing.txt]}
			try {any [attempt [read %nothing.txt] "Empty"]}

		step "raise"
			in "Python" {if price > money:
    raise ValueError("Not enough money")}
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

	lesson "Files" "Read, write, folders and saved values" [
		step "open"
			in "Python" {with open("notes.txt", "w") as f:
    f.write("Learn Red\n")
with open("notes.txt", "a") as f:
    f.write("Draw a cat\n")}
			{There is no file to open or to close. `%` starts the name of a file:}
			try {write %notes.txt "Learn Red^^/"}
			try {write/append %notes.txt "Draw a cat^^/"}
			try {read %notes.txt}
			#either config/OS = 'Web [
				{In this page, your browser keeps the files.}
			][
				{The files are in the folder that `what-dir` gives.}
			]

		step "Line by line"
			in "Python" {for line in open("notes.txt"):
    print("-", line.strip())}
			{`/lines` gives a list of lines, without their ends. It also writes one:}
			try {write/lines %notes.txt ["Learn" "Sleep"]}
			try {read/lines %notes.txt}
			try {foreach line read/lines %notes.txt [
	print ["-" line]
]}

		step "pathlib and os"
			in "Python" {Path("draft.txt").exists()
os.listdir(".")
os.remove("draft.txt")
Path("photo.png").suffix}
			try {write %draft.txt "Nothing yet"}
			try {exists? %draft.txt}
			try {size? %draft.txt}
			{A folder ends with a slash. `read` gives its contents:}
			try {read %./}
			try {delete %draft.txt}
			try {suffix? %photo.png}
			try {rejoin [%photos/ "cat" ".png"]}

		step "pickle"
			in "Python" {pickle.dump(data, file)
data = pickle.load(file)}
			{`save` writes any value, and `load` reads it back:}
			try {save %todo.txt ["Learn Red" 25-Dec-2026]}
			try {load %todo.txt}
			{The file contains what you would type, so you can read it and change it too:}
			try {print read %todo.txt}
	]

	lesson "CSV, JSON and the web" "Exchange data with other programs" [
		step "json"
			in "Python" {json.dumps(user, indent=2)
json.loads(text)}
			try {user: #[name: "Nina" tags: ["a" "b"]]}
			try {to-json user}
			try {print to-json/pretty user "  "}
			try {load-json {{"name": "Bob", "age": 45}}}

		step "Files"
			in "Python" {with open("user.json", "w") as f:
    json.dump(user, f)}
			{The name of the file is enough to choose the format:}
			try {save %user.json #[name: "Nina" age: 32]}
			try {print read %user.json}
			try {load %user.json}

		step "csv"
			in "Python" {for row in csv.reader(file):
    print(row[0], "is", row[1])}
			try {write %team.csv {Nina,32
Bob,45
}}
			try {rows: load %team.csv}
			try {foreach row rows [
	print [row/1 "is" row/2]
]}
			{With `/header` and `/as-records`, each row becomes a map, as with `DictReader`:}
			try {load-csv/header/as-records {name,age
Nina,32}}

		step "requests"
			in "Python" {data = requests.get(url).json()
data["description"]}
			{`read` and `load` accept a web address. `load` also makes values from the text:}
			try {data: load
	https://api.github.com/repos/red/red}
			try {data/description}
			try {data/stargazers_count}
	]

	lesson "Dates and times" "datetime, timedelta and sleep" [
		step "A date is a value"
			in "Python" {day = date(2026, 12, 25)
day.month
day.isoweekday()     # 5
datetime.now()}
			try {day: 25-Dec-2026}
			try {day/month}
			try {day/weekday}
			try {now}
			try {pick system/locale/months day/month}
			try {pick system/locale/days day/weekday}

		step "Calculate"
			in "Python" {day + timedelta(days=10)
(day - date(2026, 1, 1)).days}
			{A number of days is a number:}
			try {day: 25-Dec-2026}
			try {day + 10}
			try {day - 1-Jan-2026}
			{Each part can change. If a month is too great, the year follows:}
			try {day/month: day/month + 1}
			try {day}

		step "Times"
			in "Python" {timedelta(hours=2, minutes=45) * 2
b - a      # two datetimes}
			try {2:45 * 2}
			try {to integer! 0:01:30}
			{Between two dates with their hours, use `difference`:}
			try {difference 25-Dec-2026/18:00
	24-Dec-2026/9:30}

		step "strftime"
			in "Python" {day.strftime("%d/%m/%Y")}
			{Take the parts that you need:}
			try {day: 5-Mar-2026}
			try {rejoin [day/day "/" day/month "/" day/year]}
			try {rejoin [
	pad/left/with day/day 2 #"0" "/"
	pad/left/with day/month 2 #"0" "/"
	day/year
]}

		step "sleep"
			in "Python" {time.sleep(2)}
			{The window of a program stays alive while it waits:}
			try {wait 2 print "Two seconds later"}
			{In a window, an element with a `rate` does something at regular times:}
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
	]

	lesson "Regular expressions" "The same patterns, in words" [
		step "fullmatch"
			in "Python" {re.fullmatch(r"\d{4}-\d\d", "2026-12")}
			{A `charset` is a set of characters, like `\d` or `[a-z]`. A rule for `parse` is a block, with numbers for the
				repetitions:}
			try {digit: charset "0123456789"}
			try {parse "2026-12" [4 digit "-" 2 digit]}
			try {parse "2026-1" [4 digit "-" 2 digit]}
			{The rule must describe the whole text. For the rest, add `to end`, and you get `re.match`:}
			try {parse "2026-12-25" [4 digit to end]}

		step "Repetitions and choices"
			in "Python" {r"(\+\d+ )?\d+( \d+)*"}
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
			in "Python" {m = re.fullmatch(r"(.+)@(.+)", address)
name, host = m.groups()}
			{`copy` gives a part of the text to a word:}
			try {parse "nina@example.com" [
	copy name to "@" skip
	copy host to end
]}
			try {print [name "at" host]}
			{`to` goes to a place. `skip` jumps over one character.}

		step "findall and sub"
			in "Python" {re.findall(r"\d+", phrase)
re.sub(r"\d+", "many", phrase)}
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

	lesson "Modules" "import, names and the standard library" [
		step "import"
			in "Python" {# tools.py
def double(n): return n * 2
# main.py
from tools import *}
			{A Red file has a header, and `do` evaluates it. All the words that it defines are then yours:}
			try {write %tools.red {
	Red []
	double: func [n][n * 2]
}}
			try {do %tools.red}
			try {double 21}

		step "Names"
			in "Python" {import shapes
shapes.measure_square(4)}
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
			{As in a module, a path can also change a word of the context:}
			try {shapes/unit: "m2"}
			try {shapes/measure-square 10}

		step "Batteries included"
			in "Python" {import datetime, decimal, json, csv
import re, random, math, os, pathlib
import tkinter, zlib, hashlib, urllib}
			{All this is in Red itself, in one small file, and there is nothing to import. Ask for the list of the functions
				with a part of their name:}
			try {? json}
			try {? csv}
			try {checksum "Red" 'SHA256}
			{So the scripts of Try Red have no dependency at all.}

		step "Command line"
			in "Python" {if __name__ == "__main__":
    main(sys.argv[1:])}
			{A script is evaluated from its start to its end, so it needs no main function. Its arguments are here:}
			try {system/options/args}
			{The list is empty here. It is not when you start a script from a terminal:}
			in "Command line" {red report.red 2026 --short}
	]

	lesson "What you gain" "Windows, texts and tools, in one file" [
		step "Comprehensions without limits"
			in "Python" {[n * n for n in range(1, 6)]}
			try {collect [repeat n 5 [keep n * n]]}
			{`collect` is not a syntax, but a function that takes a block. So `keep` can be anywhere: after a test, in several
				loops, in a function that you call...}
			try {collect [
	foreach word ["red" "is" "small"][
		if 2 < length? word [keep word]
	]
]}

		step "Values without modules"
			in "Python" {from datetime import date
date(2030, 1, 1) - date.today()}
			try {1-Jan-2030 - now/date}
			{Red has about fifty types of values with their own notation: dates, times, prices, colors, sizes, files, web
				addresses...}
			try {10:30 + 0:45}
			try {$19.95 * 3}
			try {write %notes.txt "Learn Red"}
			try {read %notes.txt}
			#if config/OS = 'Web [{In this page, your browser keeps the files.}]

		step "Windows"
			in "Python" {import tkinter as tk
root = tk.Tk()
box = tk.Text(root)
box.pack()
# ... and the code to count the words}
			{One block describes the window. The first `react` counts the words each time you type, the second one
				follows the size of the window:}
			code {Red [Title: "Word counter" Needs: View]

view/flags [
	title "Word counter"
	below
	text 300 bold react [
		words: split trim copy story/text " "
		face/text: rejoin [length? words " words"]
	]
	story: area 300x160 "Write your story here"
		react [face/size: face/parent/size - 20x53]
] 'resize
}
			task {Show the number of letters too, with `length? story/text`.}

		step "Rules instead of regular expressions"
			in "Python" {r"^^(\S+) (\S+) (.*)$"}
			{`parse` compares a text with a rule that you can read, and that can contain some code. This one looks for the
				errors in a journal:}
			code {Red [Title: "Journal"]

journal: {10:32 error disk full
10:35 info user Nina
10:41 error no network
}

parse journal [
	some [
		copy hour to " " skip
		copy level to " " skip
		copy message to newline skip
		(if level = "error" [print [hour message]])
	]
]
}
			{The tour has a whole chapter about `parse`, which also reads blocks.}

		step "One file to give"
			{No interpreter to install, no virtual environment and no list of packages. Red itself is one small file, and its
				compiler makes one executable file from your script, with its windows:}
			in "Command line" {redc -r counter.red}
			{You are ready for the tour. Its first chapter will be easy, and the second one starts with the heart of Red:
				code is data.}
	]
]
