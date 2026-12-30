Red [
	Title: "Lessons for those who know Java"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]

[
	chapter java "From Java to Red" "What you know, said in Red"

	lesson "Less to write" "Values, functions and collections" [
		step "Hello"
			in "Java" {class Hello {
  public static void main(String[] args) {
    System.out.println("Hello");
  }
}}
			try {print "Hello"}
			{This is the whole program. A file only needs a header before it:}
			code {Red [Title: "Hello"]

print "Hello"
print ["Today is" now/date]
}
			{No class and no entry point: a script is read from its start to its end.}

		step "Types"
			in "Java" {int count = 10;
String name = "Nina";}
			try {count: 10}
			try {name: "Nina"}
			{A colon after a word gives it a value. The values have a type, the words do not:}
			try {type? count}
			{Red never converts a value without being told to:}
			try {count + "5"}
			try {count + to integer! "5"}
			{There are about fifty types, most of them with their own notation: dates, times, prices, colors...}
			try {25-Dec-2026 + 100}
			try {$19.95 * 3}

		step "Functions"
			in "Java" {static int surface(int w, int h) {
  return w * h;
}}
			try {surface: func [
	w [integer!]
	h [integer!]
][
	w * h
]}
			try {surface 4 3}
			{A call needs no parentheses and no commas. The last value is the result.}
			{The types of the arguments are optional. Red checks them at each call:}
			try {surface 4 "3"}

		step "Collections"
			in "Java" {var names = new ArrayList<String>();
names.add("Nina");
var ages = new HashMap<String, Integer>();
ages.put("Nina", 32);}
			{A *block* is a list. The first element has the number 1:}
			try {names: ["Nina"]}
			try {append names "Bob"}
			try {names/1}
			try {foreach name names [print name]}
			{A *map* has keys and values:}
			try {ages: #["Nina" 32]}
			try {put ages "Bob" 45}
			try {select ages "Bob"}

		step "Conditions"
			in "Java" {String part = hour < 12 ? "AM" : "PM";}
			try {hour: 9}
			try {part: either hour < 12 ["AM"]["PM"]}
			{`either` takes two blocks, the second one for `else`. `if` takes only one:}
			try {if hour < 12 [print "Good morning"]}
			{`case` and `switch` return a value too:}
			try {print case [
	hour < 12 ["morning"]
	hour < 18 ["afternoon"]
	true      ["evening"]
]}
	]

	lesson "What will surprise you" "Five differences to know from the start" [
		step "From left to right"
			in "Java" {2 + 3 * 4    // 14}
			try {2 + 3 * 4}
			{No operator has priority over another one: Red reads from left to right.}
			{*It is a huge improvement for programmers*: there are no priorities to remember. Java ranks its operators
				on 14 levels, and you need this table in mind to write a line, then each time you read one. In Red,
				one rule replaces it, for all the operators, even the ones that you create.}
			{Parentheses do the rest:}
			try {2 + (3 * 4)}
			{The argument of a function includes the operators that follow it:}
			try {absolute 3 - 10}
			{So put the call in parentheses when you want to continue after it:}
			try {(absolute 3 - 10) + 1}

		step "True, false and equal"
			in "Java" {if (text.contains("Red")) ...
a.equals(b)}
			{A condition accepts any value, and only `false` and `none` are false. So a search is a condition:}
			try {if find "Learn Red" "Red" [print "Found"]}
			{`=` compares the contents, as `equals` does. `same?` compares the references:}
			try {[1 [2 3]] = [1 [2 3]]}
			try {same? [1 [2 3]] [1 [2 3]]}
			{Texts are compared without the case of their letters, unless you use `==`:}
			try {"Red" = "RED"}
			try {"Red" == "RED"}

		step "Texts can change"
			in "Java" {var text = new StringBuilder("Re");
text.append("d");}
			{A text is a list of characters. The functions of the lists work for it, and change it:}
			try {text: "Re"}
			try {append text "d"}
			try {text}
			{The texts and the blocks written in your code are values too. Each call finds the same ones:}
			code {Red [Title: "Literals"]

add-item: func [item /local list][
	list: []
	append list item
]

probe add-item "tea"
probe add-item "milk"
}
			task {Write `list: copy []` in the function, and run it again. This gives a new block to each call.}

		step "Positions instead of iterators"
			in "Java" {letters.indexOf("c")    // 2}
			{`find` does not return a number. It returns the same list, seen from the place of the value:}
			try {letters: [a b c d e]}
			try {place: find letters 'c}
			{The other functions work from this place:}
			try {copy/part place 2}
			try {insert place 'x}
			try {letters}

		step "Objects without classes"
			in "Java" {class User {
  String name = "Nina";
  void hello() {
    System.out.println("I am " + name);
  }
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
			{The model of an object is another object: no class, no interface and no factory.}
			try {bob/name: "Robert"}
			try {bob/hello}
	]

	lesson "Variables and types" "Types, conversions and null" [
		step "Types belong to the values"
			in "Java" {int count = 10;
var price = 12.5;
final String city = "Oslo";}
			{A word has no type, so it can receive any value:}
			try {count: 10}
			try {count: "ten"}
			{`type?` gives the type of a value. Each type also has its own question:}
			try {type? count}
			try {string? count}
			try {float? 12.5}
			{And `final`? There is none: any word can receive another value.}

		step "Everything is a value"
			in "Java" {List<Object> list =
  List.of(12, "two", 3.0);}
			{There are no primitive types and no boxes around them. A list holds anything:}
			try {list: [12 "two" 3.0 %photo.png 10:30]}
			try {foreach value list [
	print [type? value value]
]}

		step "Conversions"
			in "Java" {(int) 3.9                 // 3
Integer.parseInt("42")    // 42
String.valueOf(42)        // "42"}
			{One function, `to`, makes all the conversions:}
			try {to integer! 3.9}
			try {to integer! "42"}
			try {to string! 42}
			{`load` reads a text as the console does, and finds the type by itself:}
			try {load "42"}
			try {load "25-Dec-2026"}
			{`attempt` returns `none` instead of an error:}
			try {to integer! "four"}
			try {attempt [to integer! "four"]}

		step "null"
			in "Java" {String city = null;
if (city == null) ...}
			{`none` is a value with its own type, not a missing object. It is false in a condition:}
			try {city: none}
			try {unless city [print "No city"]}
			{A word that never received a value is an error. `value?` asks the question without one:}
			try {country}
			try {value? 'country}

		step "Several values at once"
			in "Java" {int x = 10, y = 20;
int old = x;
x = y;
y = old;}
			{`set` gives values to several words:}
			try {set [x y] [10 20]}
			{`reduce` evaluates each value of a block. With it, two words can exchange their values:}
			try {set [x y] reduce [y x]}
			try {print [x y]}
	]

	lesson "Numbers" "Operators, Math, prices and chance" [
		step "Operators"
			in "Java" {7 / 2              // 3
7 / 2.0            // 3.5
7 % 2              // 1
count += 1;}
			{A division gives an integer only when it is exact:}
			try {7 / 2}
			try {6 / 2}
			try {to integer! 7 / 2}
			try {7 % 2}
			{There is no `+=` and no `++`:}
			try {count: 10}
			try {count: count + 1}

		step "Overflow"
			in "Java" {int n = Integer.MAX_VALUE;
n + 1              // -2147483648}
			{An integer has 32 bits, as an `int`. When the result is too great, it becomes a float, and not a negative
				number:}
			try {n: 2147483647}
			try {n + 1}
			try {type? n + 1}
			{A float is not always exact. `=` accepts this, `==` does not:}
			try {0.1 + 0.2 = 0.3}
			try {0.1 + 0.2 == 0.3}

		step "Math"
			in "Java" {Math.pow(2, 10)
Math.max(3, 8)
Math.abs(-5)
Math.sqrt(16)
Math.floor(3.7)}
			try {2 ** 10}
			try {max 3 8}
			try {absolute -5}
			try {square-root 16}
			try {round/floor 3.7}
			{`round/to` takes the step that you want:}
			try {round/to 3.14159 0.01}
			try {round/to 17 5}

		step "BigDecimal"
			in "Java" {new BigDecimal("0.10")
  .add(new BigDecimal("0.20"))}
			{The type `money!` is made for prices. It counts exactly, and has the usual operators:}
			try {$0.10 + $0.20}
			try {$80 * 15%}
			try {$10 / 3}

		step "Random"
			in "Java" {new Random().nextInt(6) + 1
Collections.shuffle(names);}
			try {random 6}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {random names}
			try {random/only names}
			{Red gives the same series each time it starts, which helps to find mistakes. For a real surprise, start from the
				time:}
			try {random/seed now/time/precise}
			task {Throw two dice and print their sum: `print (random 6) + random 6`.}
	]

	lesson "Strings" "Characters, search, StringBuilder and formats" [
		step "Characters"
			in "Java" {String phrase = "Learn Red";
phrase.length()       // 9
phrase.charAt(0)      // 'L'
(char) ('A' + 1)      // 'B'}
			{A text is a list of characters, so the functions of the lists work for it:}
			try {phrase: "Learn Red"}
			try {length? phrase}
			try {phrase/1}
			try {last phrase}
			{A character has its own notation:}
			try {#"A" + 1}
			try {to integer! #"A"}

		step "Search"
			in "Java" {phrase.contains("Red")        // true
phrase.indexOf("Red")         // 6
phrase.startsWith("Learn")    // true}
			{`find` replaces the three. It returns the text from the place that it found, or `none`:}
			try {phrase: "Learn Red"}
			try {find phrase "Red"}
			try {find phrase "Java"}
			try {if find phrase "Red" [print "Found"]}
			try {index? find phrase "Red"}
			try {find/match phrase "Learn"}

		step "Cut"
			in "Java" {phrase.substring(0, 5)     // "Learn"
phrase.substring(6)        // "Red"
"  Red ".strip()           // "Red"}
			try {phrase: "Learn Red"}
			try {copy/part phrase 5}
			try {copy skip phrase 6}
			try {trim "  Red "}
			{No need to count: `copy/part` also accepts a place, and `find/tail` gives the place after what it found.}
			try {copy/part phrase find phrase " "}
			try {find/tail phrase " "}

		step "StringBuilder"
			in "Java" {var text = new StringBuilder("Red");
text.append(" is small").insert(0, "> ");
phrase.toUpperCase()
phrase.replace("Red", "to draw")}
			{Every text of Red can change. Make a copy when you want to keep the first one:}
			try {phrase: "Learn Red"}
			try {uppercase copy phrase}
			try {replace copy phrase "Red" "to draw"}
			try {phrase}
			try {append phrase " today"}
			try {insert phrase "> "}
			try {phrase}
			{`append/dup` repeats:}
			try {append/dup "" "-" 20}

		step "split and join"
			in "Java" {"tea,milk".split(",")
String.join(", ", list)}
			try {split "tea,milk,bread" ","}
			{`rejoin` joins values, and `form` puts a space between them:}
			try {rejoin ["tea" 4 2]}
			try {form ["tea" "milk" "bread"]}
			{For another separator, put it before each value, then skip the first one with `next`:}
			code {Red [Title: "Join"]

join-list: function [separator [string!] list [block!]][
	rejoin next collect [
		foreach value list [
			keep separator
			keep value
		]
	]
]

print join-list ", " ["tea" "milk" "bread"]
}
			task {Print the same list with one value per line. The separator is `"^^/"`: in a text, `^^/` starts a new line.}

		step "Formats and text blocks"
			in "Java" {String.format("%03d", 7)
String.format("%-10s%4d", name, age)
"""
Dear Nina,
See you soon"""}
			try {pad/left/with 7 3 #"0"}
			try {rejoin [pad "Nina" 10 pad/left 32 4]}
			{A text between braces can have several lines, and quotes:}
			try {letter: {Dear Nina,
See you "soon"}}
			try {print letter}
	]

	lesson "Conditions" "else if, switch, &&, || and !" [
		step "else if"
			in "Java" {int price;
if (age < 12) price = 5;
else if (age < 18) price = 8;
else price = 12;}
			{`case` takes tests and blocks. It evaluates the block of the first test that succeeds, and returns its value:}
			try {age: 15}
			try {price: case [
	age < 12 [5]
	age < 18 [8]
	true     [12]
]}

		step "switch"
			in "Java" {String plan = switch (day) {
  case "sat", "sun" -> "Rest";
  case "fri" -> "Nearly there";
  default -> "Work";
};}
			{This is nearly the same, for any type of value:}
			try {day: "sun"}
			try {plan: switch/default day [
	"sat" "sun" ["Rest"]
	"fri"       ["Nearly there"]
]["Work"]}

		step "And, or, not"
			in "Java" {if (age > 12 && age < 18) ...
if (day.equals("sat")
    || day.equals("sun")) ...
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
			in "Java" {String name = nickname != null
  ? nickname : "Nobody";
Optional.ofNullable(nickname)
  .orElse("Nobody");}
			{`any` returns the first value that is not `none` or `false`:}
			try {nickname: none}
			try {any [nickname "Nobody"]}
			{`all` returns its last value, or `none` when a test fails. So it goes through values that may be missing:}
			try {user: #[name: "Nina"]}
			try {all [user/address user/address/town]}

		step "Comparisons"
			in "Java" {a.equals(b)
date1.isAfter(date2)
"apple".compareTo("banana") < 0}
			{The same operators work for all the types that have an order:}
			try {"apple" < "banana"}
			try {25-Dec-2026 > 1-Jan-2026}
			try {10:30 < 12:00}
			try {3 <> 4}
	]

	lesson "Loops" "for, while, break, continue and labels" [
		step "for"
			in "Java" {for (int i = 1; i <= 3; i++) {
  System.out.println(i);
}}
			try {repeat i 3 [print i]}
			{You don't need the number? `loop` is enough:}
			try {loop 3 [print "Red"]}
			{Another start or another step is a simple calculation:}
			try {repeat i 5 [print i * 10]}

		step "for each"
			in "Java" {for (String name : names) {
  System.out.println(name);
}}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {foreach name names [print name]}
			{With the positions, `names/:i` reads the element whose number is in `i`:}
			try {repeat i length? names [
	print [i names/:i]
]}
			{`foreach` can also take several values at each turn:}
			try {foreach [name age] ["Nina" 32 "Bob" 45] [
	print [name "is" age]
]}

		step "while"
			in "Java" {while (n > 1) {
  n = n / 2;
}
do {
  dice = random.nextInt(6) + 1;
} while (dice != 6);}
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

		step "break and continue"
			in "Java" {for (int n : numbers) {
  if (n < 0) continue;
  if (n > 10) break;
  System.out.println(n);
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

		step "Labels"
			in "Java" {search:
for (int[] row : grid)
  for (int n : row)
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

	lesson "Methods" "Local variables, overloading and results" [
		step "Local variables"
			in "Java" {int countLetters(String text, char c) {
  int total = 0;
  ...
  return total;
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

		step "Overloading"
			in "Java" {String describe(int n) { ... }
String describe(String s) { ... }
String describe(LocalDate d) { ... }}
			{One function can accept several types, and choose what it does:}
			code {Red [Title: "Several types"]

describe: func [value [integer! string! date!]][
	switch type?/word value [
		integer! ["a number"]
		string!  ["a text"]
		date!    ["a day"]
	]
]

print describe 12
print describe "Nina"
print describe 25-Dec-2026
}
			{Any other type is refused:}
			try {describe 12.5}

		step "Optional arguments"
			in "Java" {void greet(String name) { greet(name, 1); }
void greet(String name, int times) { ... }}
			{Here is what replaces the other overloads. An optional argument follows a *refinement*, a name that starts with
				a slash:}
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
			in "Java" {double mean(int... numbers) { ... }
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
			in "Java" {record Limits(int low, int high) {}
Limits findLimits(List<Integer> numbers) {
  return new Limits(...);
}}
			{A block is enough. `reduce` makes one with the results, and `set` gives them to words:}
			code {Red [Title: "Several results"]

find-limits: function [numbers [block!]][
	sorted: sort copy numbers
	reduce [first sorted last sorted]
]

set [low high] find-limits [8 3 12 5]
print ["From" low "to" high]
}
			{There is no `return` at the end, since the last value is the result. `return` serves to leave early.}
	]

	lesson "Lambdas" "Functions as values, comparators and recursion" [
		step "Function"
			in "Java" {UnaryOperator<Integer> triple = n -> n * 3;
triple.apply(2)
triple.andThen(triple).apply(2)    // 18}
			{Every function is a value, and all the calls look the same. With a colon *before* its name, you get the function
				itself:}
			try {triple: func [n][n * 3]}
			try {triple 2}
			try {:triple}
			try {twice: func [f [function!] n][f f n]}
			try {twice :triple 2}

		step "Comparator"
			in "Java" {names.sort(
  Comparator.comparing(String::length));}
			{This function tells `sort` whether `a` comes before `b`. It needs no name and no interface:}
			try {sort/compare ["Nina" "Bob" "Alexander"]
	func [a b][(length? a) < length? b]}
			{In many cases, a block replaces the lambda. This is what `foreach` and the actions of a window do.}

		step "Closures"
			in "Java" {Supplier<Integer> makeCounter() {
  int[] count = {0};
  return () -> ++count[0];
}}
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
			in "Java" {Function<Integer, Integer> adder(int n) {
  return x -> x + n;
}}
			{The body of a function is a block. So `compose` can write the value of `n` in it:}
			try {make-adder: func [n][
	func [x] compose [x + (n)]
]}
			try {add-five: make-adder 5}
			try {add-five 10}
			{Look at the function that you got:}
			try {:add-five}

		step "Recursion"
			in "Java" {static long factorial(int n) {
  return n < 2 ? 1 : n * factorial(n - 1);
}}
			try {factorial: func [n [integer!]][
	either n < 2 [1][n * factorial n - 1]
]}
			try {factorial 10}
			{The argument of `factorial` is `n - 1`: a function takes the operators that follow it.}
	]

	lesson "Arrays and lists" "Add, remove, sort, cut and grids" [
		step "Arrays"
			in "Java" {int[] scores = new int[5];
scores[0] = 8;
scores.length
scores[9]      // an exception}
			{There is no fixed size: every block can grow. `append/dup` fills one:}
			try {scores: append/dup [] 0 5}
			try {scores/1: 8}
			try {length? scores}
			{A place that does not exist gives `none`:}
			try {scores/9}
			{For many numbers, a `vector!` takes less memory. It also calculates all of them at once:}
			try {sizes: make vector! [2 3 5]}
			try {sizes * 10}

		step "ArrayList"
			in "Java" {list.add("tea");
list.add(0, "milk");
list.remove(list.size() - 1);
list.get(i)
list.set(0, "cake");}
			try {list: ["bread" "jam"]}
			try {append list "tea"}
			{`insert` returns the place after the new value. The list itself has changed:}
			try {insert list "milk"}
			try {list}
			try {take/last list}
			try {list/1: "cake"}
			{A colon reads the number in a word:}
			try {i: 2}
			try {list/:i}

		step "Parts of a list"
			in "Java" {letters.subList(1, 3)
letters.subList(1, 3).clear();
a.addAll(b);}
			{Go to a place with `at`, then copy or remove a part:}
			try {letters: [a b c d e]}
			try {copy/part at letters 2 2}
			try {remove/part at letters 2 2}
			try {letters}
			{`append` adds the values of a block. With `/only`, it adds the block itself:}
			try {append [1 2] [3 4]}
			try {append/only [1 2] [3 4]}

		step "Search and sort"
			in "Java" {prices.contains(30)
prices.indexOf(30)        // 2
Collections.sort(prices);
Collections.reverse(prices);}
			try {prices: [12 5 30 8]}
			try {if find prices 30 [print "Found"]}
			try {index? find prices 30}
			{`sort` and `reverse` change the list, as in Java. Copy it to keep the first one:}
			try {sort copy prices}
			try {sort/reverse copy prices}
			try {prices}

		step "Two dimensions"
			in "Java" {int[][] grid = {{1, 2}, {3, 4}};
grid[1][0]     // 3}
			try {grid: [[1 2] [3 4]]}
			try {grid/2/1}
			try {grid/2/1: 30}
			try {foreach row grid [print row]}
	]

	lesson "Maps and sets" "HashMap, HashSet, counts and order" [
		step "HashMap"
			in "Java" {var ages = new HashMap<String, Integer>();
ages.put("Nina", 32);
ages.get("Nina")
ages.getOrDefault("Al", 0)
ages.remove("Nina");}
			{A key can be a text, a number, a date... `put` and `select` accept them all:}
			try {ages: #["Nina" 32]}
			try {put ages "Bob" 45}
			try {select ages "Bob"}
			{A key that does not exist gives `none`, so `any` gives the default value:}
			try {select ages "Al"}
			try {any [select ages "Al" 0]}
			try {remove/key ages "Nina"}

		step "Words as keys"
			in "Java" {user.put("name", "Nina");
user.get(field)}
			{When the keys are words, a path reads and changes the values:}
			try {user: #[name: "Nina" age: 32]}
			try {user/age: user/age + 1}
			try {user/town: "Oslo"}
			{A colon reads the key in a word:}
			try {field: 'name}
			try {user/:field}

		step "Loop"
			in "Java" {for (var entry : ages.entrySet()) {
  System.out.println(entry.getKey()
    + " " + entry.getValue());
}}
			try {ages: #["Zoe" 28 "Bob" 45]}
			try {foreach [name age] ages [
	print [name "is" age]
]}
			{The keys keep the order of their creation. For another one, sort them, as a `TreeMap` does:}
			try {foreach name sort keys-of ages [
	print [name ages/:name]
]}

		step "Count things"
			in "Java" {for (String word : words)
  counts.merge(word, 1, Integer::sum);}
			code {Red [Title: "Count words"]

words: split "red is small and red is fast" " "
counts: make map! 10

foreach word words [
	counts/:word: 1 + any [counts/:word 0]
]

probe counts
}
			task {Print only the words that appear twice.}

		step "HashSet"
			in "Java" {new HashSet<>(List.of(3, 1, 3, 2))
a.retainAll(b);
a.removeAll(b);}
			{There is no type for the sets. A few functions treat a list as a set, and return a new list:}
			try {unique [3 1 3 2 1]}
			try {union [1 2 3] [2 3 4]}
			try {intersect [1 2 3] [2 3 4]}
			try {exclude [1 2 3] [2]}
			{They also work for texts:}
			try {unique "banana"}
	]

	lesson "Streams" "filter, map, sum and groups" [
		step "filter and map"
			in "Java" {prices.stream()
  .filter(p -> p > 10)
  .map(p -> p * 2)
  .toList()}
			{`collect` returns a block with all the values that `keep` receives. A chain of calls becomes one loop:}
			try {prices: [12 5 30 8]}
			try {collect [
	foreach p prices [
		if p > 10 [keep p * 2]
	]
]}
			{To take values out of the list itself, there is `remove-each`, as `removeIf`:}
			try {remove-each p prices [p < 10]}
			try {prices}

		step "sum, average and reduce"
			in "Java" {prices.stream()
  .mapToInt(Integer::intValue).sum()
numbers.stream().reduce(1, (a, b) -> a * b)}
			try {sum [12 5 30 8]}
			try {average [12 5 30 8]}
			{For the other calculations, a loop says what it does:}
			try {product: 1}
			try {foreach n [2 3 4] [
	product: product * n
]}

		step "findFirst and anyMatch"
			in "Java" {prices.stream()
  .filter(p -> p > 20).findFirst()
prices.stream().anyMatch(p -> p > 20)}
			{Stop at the first value that suits you:}
			try {prices: [12 5 30 8]}
			try {foreach p prices [
	if p > 20 [break/return p]
]}
			{The result is `none` when there is no such value. So this answers both questions.}

		step "groupingBy"
			in "Java" {words.stream().collect(
  Collectors.groupingBy(w -> w.charAt(0)))}
			code {Red [Title: "Groups"]

words: ["red" "blue" "rose" "black" "ruby"]
groups: make map! 10

foreach word words [
	letter: first word
	unless groups/:letter [groups/:letter: make block! 4]
	append groups/:letter word
]

probe groups
}
			task {Group the words by their length: `size: length? word`.}

		step "IntStream.range"
			in "Java" {IntStream.rangeClosed(1, 5)
  .map(n -> n * n).boxed().toList()}
			try {collect [repeat n 5 [keep n * n]]}
			{`keep` can be anywhere in the block, so two loops need no `flatMap`:}
			try {collect [
	foreach x "AB" [
		foreach y [1 2] [keep rejoin [x y]]
	]
]}
	]

	lesson "Classes" "Constructors, static, toString and private" [
		step "Constructor"
			in "Java" {class Account {
  String owner;
  double balance = 0;
  Account(String owner) {
    this.owner = owner;
  }
  void deposit(double n) { balance += n; }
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

		step "toString and equals"
			in "Java" {@Override
public String toString() {
  return "User[name=" + name + "]";
}}
			{Nothing to write: every object can be shown, compared and copied.}
			try {user: object [name: "Nina" age: 32]}
			try {print user}
			try {twin: copy user}
			try {twin = user}
			try {same? twin user}
			{You can also look inside:}
			try {words-of user}
			try {if in user 'age [print "It has an age"]}

		step "static"
			in "Java" {class Shapes {
  static final int SIDES = 4;
  static int measure(int side) { ... }
}}
			{A function does not need a class. When you want a common name for some words, put them in a `context`, which is
				another name for `object`:}
			try {shapes: context [
	sides: 4
	measure: func [side][sides * side]
]}
			try {shapes/measure 5}

		step "Getters"
			in "Java" {double getArea() {
  return width * height;
}}
			{In a *reactor*, a field can depend on others. It is calculated when they change, not each time you read it:}
			try {room: make reactor! [
	w: 4
	h: 3
	relate area: [w * h]
]}
			try {room/w: 10}
			try {room/area}

		step "private"
			in "Java" {class Counter {
  private int count = 0;
  int next() { return ++count; }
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

	lesson "Inheritance and interfaces" "extends, super, implements, instanceof" [
		step "extends and super"
			in "Java" {class Dog extends Animal {
  @Override void speak() {
    super.speak();
    System.out.println("Woof!");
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

		step "Interfaces"
			in "Java" {interface Shape { double area(); }
class Circle implements Shape { ... }
class Square implements Shape { ... }}
			{There is nothing to declare. An object suits you when it has the words that you use:}
			code {Red [Title: "Shapes"]

circle: object [
	radius: 2
	area: does [round pi * radius * radius]
]

square: object [
	side: 4
	area: does [side * side]
]

foreach shape reduce [circle square] [
	print ["Area:" shape/area]
]
}
			{`does` makes a function without arguments.}
			task {Add a rectangle to the list.}

		step "instanceof"
			in "Java" {if (shape instanceof Circle c) {
  System.out.println(c.radius);
}}
			{The question is not what an object is, but what it has:}
			try {circle: object [radius: 2]}
			try {if in circle 'radius [
	print ["Radius:" circle/radius]
]}
			try {in circle 'side}

		step "Several parents"
			in "Java" {class Product implements Named, Priced ...}
			{`make` also puts two objects together, with their values and their functions:}
			try {named: object [name: "Tea"]}
			try {priced: object [
	price: $4
	tell: does [print ["Price:" price]]
]}
			try {product: make named priced}
			try {product/name}
			try {product/tell}
	]

	lesson "Enums and records" "Words and light objects" [
		step "enum"
			in "Java" {enum Direction { NORTH, EAST, SOUTH, WEST }
Direction heading = Direction.NORTH;}
			{A word is also a value. With an apostrophe before it, it stands for itself:}
			try {heading: 'north}
			try {switch heading [
	north [print "Up"]
	south [print "Down"]
]}
			{A block lists them all. `select` gives the value that follows:}
			try {directions: [north east south west]}
			try {if find directions heading [print "Valid"]}
			try {heading: select directions heading}

		step "record"
			in "Java" {record User(String name, int age) {}
var nina = new User("Nina", 32);
nina.name()
nina.equals(other)}
			try {nina: object [name: "Nina" age: 32]}
			try {nina/name}
			{Two objects with the same contents are equal:}
			try {nina = object [name: "Nina" age: 32]}
			{To change a value in a copy, use `make`:}
			try {older: make nina [age: 33]}

		step "Lists of records"
			in "Java" {List<User> users = List.of(
  new User("Nina", 32),
  new User("Bob", 45));}
			{Often, a block with the values side by side is enough:}
			code {Red [Title: "Users"]

users: [
	"Nina" 32
	"Bob"  45
	"Zoe"  28
]

foreach [name age] users [
	if age > 30 [print [name "is" age]]
]

probe sort/skip users 2
}
			{`/skip 2` sorts the pairs without separating them.}

		step "Points, colors and sizes"
			in "Java" {var point = new Point(3, 4);
point.translate(10, 0);
new Color(255, 128, 0).darker()}
			{The most usual records have their own type and their own notation:}
			try {point: 3x4}
			try {point/x}
			try {point + 10x0}
			try {paint: 255.128.0}
			try {paint / 2}
	]

	lesson "Exceptions" "try, catch, finally and throw" [
		step "try and catch"
			in "Java" {try {
  answer = 100 / 0;
} catch (ArithmeticException e) {
  System.out.println("It failed: " + e);
} finally {
  System.out.println("The end");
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
			{There is no `finally`: the code that follows is always evaluated. And no `throws` to declare.}
			task {Divide by 4 instead of 0, and run the script again.}

		step "Several kinds"
			in "Java" {^} catch (ArithmeticException e) {
  ...
} catch (IOException e) {
  ...
}}
			{The field `id` of an error tells its kind, so `switch` can choose the answer:}
			code {Red [Title: "Kinds of errors"]

explain: function [code [block!]][
	answer: try code
	either error? answer [
		switch/default answer/id [
			zero-divide ["You cannot divide by zero"]
			cannot-open ["This file does not exist"]
		][
			form answer
		]
	][
		answer
	]
]

print explain [100 / 4]
print explain [100 / 0]
print explain [read %nothing.txt]
}

		step "Ignore an error"
			in "Java" {String notes;
try {
  notes = Files.readString(path);
} catch (IOException e) {
  notes = "Empty";
}}
			{`attempt` returns `none` instead of an error, and `any` gives another value:}
			try {attempt [read %nothing.txt]}
			try {any [attempt [read %nothing.txt] "Empty"]}

		step "throw"
			in "Java" {if (price > money)
  throw new IllegalArgumentException(
    "Not enough money");}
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
	]

	lesson "Files" "Read, write, folders and saved values" [
		step "Read and write"
			in "Java" {Files.writeString(path, "Learn Red\n");
Files.writeString(path, "Draw a cat\n",
  StandardOpenOption.APPEND);
Files.readString(path)}
			{`%` starts the name of a file. There is no stream to open or to close:}
			try {write %notes.txt "Learn Red^^/"}
			try {write/append %notes.txt "Draw a cat^^/"}
			try {read %notes.txt}

		step "Line by line"
			in "Java" {for (String line : Files.readAllLines(path))
  System.out.println("- " + line);}
			{`/lines` gives a list of lines, without their ends. It also writes one:}
			try {write/lines %notes.txt ["Learn" "Sleep"]}
			try {read/lines %notes.txt}
			try {foreach line read/lines %notes.txt [
	print ["-" line]
]}

		step "Files and folders"
			in "Java" {Files.exists(path)
Files.size(path)
Files.list(Path.of("."))
Files.delete(path);}
			try {write %draft.txt "Nothing yet"}
			try {exists? %draft.txt}
			try {size? %draft.txt}
			{A folder ends with a slash. `read` gives its contents:}
			try {read %./}
			try {delete %draft.txt}
			{A file name is a kind of text, so the same functions work for it:}
			try {rejoin [%photos/ "cat" ".png"]}
			try {suffix? %photo.png}

		step "Serializable"
			in "Java" {var out = new ObjectOutputStream(...);
out.writeObject(list);}
			{`save` writes any value, and `load` reads it back:}
			try {save %todo.txt ["Learn Red" 25-Dec-2026]}
			try {load %todo.txt}
			{The file contains what you would type, so you can read it and change it too:}
			try {print read %todo.txt}
	]

	lesson "JSON, CSV and the web" "Without a library" [
		step "JSON"
			in "Java" {// with Jackson
var mapper = new ObjectMapper();
mapper.readValue(text, User.class);
mapper.writeValueAsString(user);}
			{There is no class to write. A map receives everything:}
			try {user: load-json {{"name": "Nina",
	"tags": ["a", "b"]}}}
			try {user/tags/2}
			try {to-json user}
			try {print to-json/pretty user "  "}

		step "CSV"
			in "Java" {// with Commons CSV
for (CSVRecord row : records)
  System.out.println(row.get(0));}
			{The name of the file is enough to choose the format:}
			try {write %team.csv {Nina,32
Bob,45
}}
			try {foreach row load %team.csv [
	print [row/1 "is" row/2]
]}
			try {save %team.json load %team.csv}
			try {read %team.json}

		step "HTTP"
			in "Java" {HttpClient.newHttpClient().send(
  HttpRequest.newBuilder(address).build(),
  BodyHandlers.ofString()).body()}
			{`read` and `load` accept a web address. `load` also makes values from the text:}
			try {data: load
	https://api.github.com/repos/red/red}
			try {data/description}
			try {data/stargazers_count}
	]

	lesson "Dates and times" "LocalDate, Duration and timers" [
		step "LocalDate"
			in "Java" {var day = LocalDate.of(2026, 12, 25);
day.getMonthValue()             // 12
day.getDayOfWeek().getValue()   // 5
LocalDateTime.now()}
			try {day: 25-Dec-2026}
			try {day/month}
			try {day/weekday}
			try {now}
			try {pick system/locale/months day/month}
			try {pick system/locale/days day/weekday}

		step "Calculate"
			in "Java" {day.plusDays(10)
ChronoUnit.DAYS.between(a, b)
day.plusMonths(1)}
			{A number of days is a number:}
			try {day: 25-Dec-2026}
			try {day + 10}
			try {day - 1-Jan-2026}
			{Each part can change. If a month is too great, the year follows:}
			try {day/month: day/month + 1}
			try {day}

		step "Duration"
			in "Java" {Duration.ofMinutes(165).multipliedBy(2)
Duration.between(a, b)}
			try {2:45 * 2}
			try {to integer! 0:01:30}
			{Between two dates with their hours, use `difference`:}
			try {difference 25-Dec-2026/18:00
	24-Dec-2026/9:30}

		step "DateTimeFormatter"
			in "Java" {day.format(DateTimeFormatter
  .ofPattern("dd/MM/yyyy"))}
			{Take the parts that you need:}
			try {day: 5-Mar-2026}
			try {rejoin [day/day "/" day/month "/" day/year]}
			try {rejoin [
	pad/left/with day/day 2 #"0" "/"
	pad/left/with day/month 2 #"0" "/"
	day/year
]}

		step "Timer and sleep"
			in "Java" {Thread.sleep(2000);
new Timer(1000, e -> showTime()).start();}
			{The windows stay alive while a script waits:}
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

	lesson "Regular expressions" "Pattern and Matcher, in words" [
		step "matches"
			in "Java" {"2026-12".matches("\\d{4}-\\d\\d")}
			{A `charset` is a set of characters, like `\d` or `[a-z]`. A rule for `parse` is a block, with numbers for the
				repetitions:}
			try {digit: charset "0123456789"}
			try {parse "2026-12" [4 digit "-" 2 digit]}
			try {parse "2026-1" [4 digit "-" 2 digit]}
			{As with `matches`, the rule must describe the whole text. For the rest, add `to end`:}
			try {parse "2026-12-25" [4 digit to end]}

		step "Repetitions and choices"
			in "Java" {"(\\+\\d+ )?\\d+( \\d+)*"}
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
			{Each part has a name, and nothing needs a backslash, let alone two.}

		step "Groups"
			in "Java" {Matcher m = Pattern.compile("(.+)@(.+)")
  .matcher(address);
if (m.matches()) name = m.group(1);}
			{`copy` gives a part of the text to a word:}
			try {parse "nina@example.com" [
	copy name to "@" skip
	copy host to end
]}
			try {print [name "at" host]}
			{`to` goes to a place. `skip` jumps over one character.}

		step "find and replaceAll"
			in "Java" {while (m.find()) list.add(m.group());
phrase.replaceAll("\\d+", "many")}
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

	lesson "Packages and programs" "import, libraries and main" [
		step "import"
			in "Java" {package tools;
public class Numbers {
  public static int twice(int n) { ... }
}
import static tools.Numbers.*;}
			{A Red file has a header, and `do` evaluates it. All the words that it defines are then yours:}
			try {write %tools.red {
	Red []
	twice: func [n][n * 2]
}}
			try {do %tools.red}
			try {twice 21}
			{A file can define as many things as you like, and its name is free.}

		step "Packages"
			in "Java" {shapes.Measures.square(4)}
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
			{A path can also change a word of the context:}
			try {shapes/unit: "m2"}
			try {shapes/measure-square 10}

		step "Libraries"
			in "pom.xml" {<dependency>
  <groupId>com.google.code.gson</groupId>
  <artifactId>gson</artifactId>
</dependency>}
			{Dates, exact prices, windows, drawings, reactions, JSON, CSV, images: all this is in Red itself, in one small file.
				Ask for the list of the functions with a part of their name:}
			try {? json}
			try {? csv}
			{So the scripts of Try Red have no dependency at all.}

		step "main"
			in "Java" {public static void main(String[] args) {
  if (args.length > 0) ...
}}
			{A script is evaluated from its start to its end, so it needs no `main`. Its arguments are here:}
			try {system/options/args}
			{The list is empty here. It is not when you start a script from a terminal:}
			in "Command line" {red report.red 2026 --short}
	]

	lesson "What you gain" "Code as data, windows and reactions" [
		step "Code is a value"
			in "Java" {Runnable code =
  () -> System.out.println("Hello");
code.run();}
			try {code: [print "Hello"]}
			try {do code}
			try {loop 3 code}
			{A block of code is a list, which a program can read and change. This replaces reflection, annotations and
				generated classes:}
			try {append code [print now/time]}
			try {do code}

		step "Windows"
			in "Java" {var button = new JButton("Add one");
button.addActionListener(e -> addOne());
panel.add(button);}
			{One block describes the window, its look and its actions:}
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

		step "No getter, no setter, no listener"
			in "Java" {void setWidth(int width) {
  int old = this.width;
  this.width = width;
  changes.firePropertyChange("width",
    old, width);
}}
			{In a *reactor*, a field can depend on others. Red knows when it must be calculated again:}
			try {room: make reactor! [
	width:	4
	depth:	3
	relate surface: [width * depth]
]}
			try {room/surface}
			try {room/width: 10}
			try {room/surface}
			{A window can depend on such an object in the same way. The tour has a chapter about reactions.}

		step "Rules instead of regular expressions"
			in "Java" {Pattern.compile("(\\w+)=([^^;]*);?")}
			{`parse` compares a text with a rule that you can read, and that can contain some code:}
			code {Red [Title: "Settings"]

settings: "color=red;size=20;title=My notes"
values: make map! 10

parse settings [
	some [
		copy key to "=" skip
		copy value [to ";" | to end]
		(put values to word! key value)
		opt skip
	]
]

probe values
}
			try {values/title}
			{`parse` also reads blocks. This is how you make your own languages: see the tour.}

		step "One file to give"
			{No virtual machine, no class path and no build file. Red itself is one small file, and its compiler makes one
				executable file from your script, with its windows:}
			in "Command line" {redc -r counter.red}
			{You are ready for the tour. Its first chapter will be easy, and the second one starts with the heart of Red:
				code is data.}
	]
]
