Red [
	Title: "Lessons for those who know PHP"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]

[
	chapter php "From PHP to Red" "What you know, said in Red"

	lesson "Familiar ground" "Values, texts, functions, loops and arrays" [
		step "No dollar, no semicolon"
			in "PHP" {$price = 12.5;
echo $price * 2;}
			try {price: 12.5}
			try {print price * 2}
			{A colon after a word gives it a value. A semicolon starts a comment. And the dollar? It is for money:}
			try {$12.50 * 2}
			{A name can contain a dash, so put spaces around the operators:}
			try {last-price: price - 2}

		step "Texts"
			in "PHP" {echo "Hello $name!";}
			try {name: "Nina"}
			try {print ["Hello" name]}
			{`print` takes a block, and puts a space between the values. `rejoin` joins them without spaces, as the dot does:}
			try {rejoin ["Hello " name "!"]}
			{There is no `str_` and no `array_`: the same functions work for texts and for lists.}
			try {length? name}
			try {length? [a b c]}
			try {find "I like Red" "Red"}
			try {replace "I like PHP" "PHP" "Red"}

		step "Functions"
			in "PHP" {function surface(int $w, int $h) {
  return $w * $h;
}}
			try {surface: func [
	w [integer!]
	h [integer!]
][
	w * h
]}
			try {surface 4 3}
			{A call needs no parentheses and no commas. The last value is the result. The types are optional, and Red never
				converts a value to accept it:}
			try {surface 4 "3"}

		step "Conditions and loops"
			in "PHP" {foreach ($names as $name) {
  if ($name != "Bob") echo $name;
}}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {foreach name names [
	if name <> "Bob" [print name]
]}
			{`either` takes two blocks, the second one for `else`. It returns a value, so Red does not need `? :`.}
			try {hour: 9}
			try {print either hour < 12 ["AM"]["PM"]}

		step "Arrays"
			in "PHP" {$list = [3, 1, 2];
$user = ["name" => "Nina"];
$user["age"] = 32;}
			{PHP has one kind of array for everything. Red has *blocks* for the lists, and *maps* for keys and values.}
			try {list: [3 1 2]}
			try {append list 5}
			try {sort list}
			{The first element has the number 1:}
			try {list/1}
			{A path also reads or changes the values of a map:}
			try {user: #[name: "Nina"]}
			try {user/age: 32}
			try {user}
	]

	lesson "What will surprise you" "Five differences to know from the start" [
		step "From left to right"
			in "PHP" {echo 2 + 3 * 4;    // 14}
			try {2 + 3 * 4}
			{No operator has priority over another one: Red reads from left to right.}
			{*It is a huge improvement for programmers*: there are no priorities to remember. PHP ranks its operators
				on about 30 levels, and you need this table in mind to write a line, then each time you read one. In
				Red, one rule replaces it, for all the operators, even the ones that you create.}
			{Parentheses do the rest:}
			try {2 + (3 * 4)}
			{The argument of a function includes the operators that follow it:}
			try {absolute 3 - 10}
			{So put the call in parentheses when you want to continue after it:}
			try {(absolute 3 - 10) + 1}

		step "True, false and equal"
			in "PHP" {if ("0") ...     // false
"10" == "1e1"    // true}
			{Only `false` and `none` are false. Zero, an empty text and an empty block are true.}
			try {if 0 [print "Zero is true"]}
			{Nothing is converted to be compared, so there is nothing to remember:}
			try {"10" = 10}
			try {"10" = "1e1"}
			{Texts are compared without the case of their letters, unless you use `==`:}
			try {"Red" = "RED"}
			try {"Red" == "RED"}

		step "Two words, one list"
			in "PHP" {$b = $a;    // a copy of the array}
			{In Red, both words show the same block:}
			try {a: [1 2]}
			try {b: a}
			try {append b 3}
			try {a}
			{When you want a copy, ask for it: `b: copy a`. The blocks and the texts written in your code follow the same
				rule. Each call finds the same ones:}
			code {Red [Title: "Literals"]

add-item: func [item /local list][
	list: []
	append list item
]

probe add-item "tea"
probe add-item "milk"
}
			task {Write `list: copy []` in the function, and run it again. This gives a new block to each call.}

		step "Positions"
			in "PHP" {array_search("c", $letters)    // 2}
			{`find` does not return a number. It returns the same list, seen from the place of the value:}
			try {letters: [a b c d e]}
			try {place: find letters 'c}
			{The other functions work from this place:}
			try {copy/part place 2}
			try {insert place 'x}
			try {letters}

		step "Objects without classes"
			in "PHP" {class User {
  public $name = "Nina";
  function hello() {
    echo "I am " . $this->name;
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
			{There is no class, no `new` and no `$this`: in the function, `name` is the field of its object.}
			try {bob/name: "Robert"}
			try {bob/hello}
	]

	lesson "Variables and types" "Types, conversions, null and isset" [
		step "The type of a value"
			in "PHP" {gettype(12)          // "integer"
is_string("Nina")    // true
var_dump($price);}
			try {type? 12}
			try {string? "Nina"}
			{`probe` shows a value as you would write it, then returns it. You can put it anywhere in an expression:}
			try {probe [1 "two" 3.0]}
			{In PHP, a date or a file is often a text. In Red, each one has its own type:}
			try {type? 25-Dec-2026}
			try {type? %photo.png}

		step "Conversions"
			in "PHP" {"42" + 1          // 43
(int) "42"        // 42
(int) "four"      // 0}
			{Red does not turn a text into a number by itself. You ask for it with `to`:}
			try {"42" + 1}
			try {1 + to integer! "42"}
			try {to string! 42}
			{And a text that is not a number is an error, not zero. With `attempt`, the result is `none`:}
			try {to integer! "four"}
			try {attempt [to integer! "four"]}
			{`load` finds the type by itself:}
			try {load "42"}
			try {load "25-Dec-2026"}

		step "null and isset"
			in "PHP" {$city = null;
if (!$city) echo "No city";
isset($country)    // false}
			{`none` replaces `null`. It is false in a condition:}
			try {city: none}
			try {unless city [print "No city"]}
			{A word that never received a value is an error. `value?` is the `isset` of Red:}
			try {country}
			try {value? 'country}

		step "Several values at once"
			in "PHP" {[$x, $y] = [10, 20];
[$x, $y] = [$y, $x];}
			{`set` gives values to several words:}
			try {set [x y] [10 20]}
			{`reduce` evaluates each value of a block. With it, two words can exchange their values:}
			try {set [x y] reduce [y x]}
			try {print [x y]}
	]

	lesson "Numbers" "Operators, rounding, prices and chance" [
		step "Operators"
			in "PHP" {7 / 2             // 3.5
intdiv(7, 2)      // 3
7 % 2             // 1
2 ** 10           // 1024
$count += 1;}
			try {7 / 2}
			try {to integer! 7 / 2}
			try {7 % 2}
			try {2 ** 10}
			{There is no `+=` and no `++`:}
			try {count: 10}
			try {count: count + 1}

		step "Whole or not"
			in "PHP" {6 / 2               // 3
0.1 + 0.2 == 0.3    // false}
			{As in PHP, an exact division gives an integer:}
			try {type? 6 / 2}
			try {type? 7 / 2}
			{A float is not always exact. `=` accepts this, `==` does not:}
			try {0.1 + 0.2 = 0.3}
			try {0.1 + 0.2 == 0.3}

		step "round, max and abs"
			in "PHP" {round(3.14159, 2)    // 3.14
floor(3.7)           // 3
max(3, 8)            // 8
abs(-5)              // 5}
			{`round/to` takes the step that you want, instead of a number of digits:}
			try {round/to 3.14159 0.01}
			try {round/to 17 5}
			try {round/floor 3.7}
			try {max 3 8}
			try {absolute -5}

		step "Prices and percents"
			in "PHP" {number_format(80 * 0.15, 2)    // "12.00"}
			{The type `money!` is made for prices. It counts exactly, and shows two decimals:}
			try {$80 * 15%}
			try {$0.10 + $0.20 == $0.30}
			try {$10 / 3}

		step "rand"
			in "PHP" {random_int(1, 6)
shuffle($names);
$names[array_rand($names)]}
			try {random 6}
			try {names: ["Nina" "Bob" "Zoe"]}
			try {random names}
			try {random/only names}
			{Red gives the same series each time it starts, which helps to find mistakes. For a real surprise, start from the
				time:}
			try {random/seed now/time/precise}
			task {Throw two dice and print their sum: `print (random 6) + random 6`.}
	]

	lesson "Strings" "Search, cut, change, explode and implode" [
		step "Characters"
			in "PHP" {$phrase = "Learn Red";
strlen($phrase)      // 9
$phrase[0]           // "L"
strrev($phrase)}
			{A text is a list of characters, so the functions of the lists work for it:}
			try {phrase: "Learn Red"}
			try {length? phrase}
			try {phrase/1}
			try {last phrase}
			try {reverse copy phrase}

		step "Search"
			in "PHP" {str_contains($phrase, "Red")   // true
strpos($phrase, "Red")         // 6
strpos($phrase, "Learn")       // 0}
			{`find` returns the text from the place that it found, or `none`:}
			try {phrase: "Learn Red"}
			try {find phrase "Red"}
			try {find phrase "Java"}
			{You know the trap of `strpos`: its zero is false. Here, any place is true, even the first one:}
			try {if find phrase "Learn" [print "Found"]}
			try {index? find phrase "Red"}

		step "Cut"
			in "PHP" {substr($phrase, 0, 5)     // "Learn"
substr($phrase, 6)        // "Red"
trim("  Red ")            // "Red"}
			try {phrase: "Learn Red"}
			try {copy/part phrase 5}
			try {copy skip phrase 6}
			try {trim "  Red "}
			{No need to count: `copy/part` also accepts a place, and `find/tail` gives the place after what it found.}
			try {copy/part phrase find phrase " "}
			try {find/tail phrase " "}

		step "Change"
			in "PHP" {strtoupper($phrase)
ucfirst("red")
str_replace("Red", "to draw", $phrase)
str_repeat("-", 20)}
			{The functions of PHP return a new text. The ones of Red change the text that you give, so make a copy when you
				want to keep it:}
			try {phrase: "Learn Red"}
			try {uppercase copy phrase}
			try {uppercase/part "red" 1}
			try {replace/all copy phrase "Red" "to draw"}
			try {phrase}
			{`append/dup` repeats:}
			try {append/dup "" "-" 20}

		step "explode and implode"
			in "PHP" {explode(",", "tea,milk")
implode(", ", ["tea", "milk"])}
			try {split "tea,milk,bread" ","}
			{`rejoin` joins values, and `form` puts a space between them:}
			try {rejoin ["tea" 4 2]}
			try {form ["tea" "milk" "bread"]}
			{For another separator, put it before each value, then skip the first one with `next`:}
			code {Red [Title: "Implode"]

implode: function [separator [string!] list [block!]][
	rejoin next collect [
		foreach value list [
			keep separator
			keep value
		]
	]
]

print implode ", " ["tea" "milk" "bread"]
}
			task {Print the same list with one value per line. The separator is `"^^/"`: in a text, `^^/` starts a new line.}

		step "sprintf and heredoc"
			in "PHP" {sprintf("%03d", 7)       // "007"
str_pad($name, 10)
$letter = <<<END
Dear Nina,
See you soon
END;}
			try {pad/left/with 7 3 #"0"}
			try {rejoin [pad "Nina" 10 pad/left 32 4]}
			{A text between braces can have several lines, and quotes:}
			try {letter: {Dear Nina,
See you "soon"}}
			try {print letter}
	]

	lesson "Conditions" "elseif, switch, match, && and ??" [
		step "elseif"
			in "PHP" {if ($age < 12) $price = 5;
elseif ($age < 18) $price = 8;
else $price = 12;}
			{`case` takes tests and blocks. It evaluates the block of the first test that succeeds, and returns its value:}
			try {age: 15}
			try {price: case [
	age < 12 [5]
	age < 18 [8]
	true     [12]
]}

		step "switch and match"
			in "PHP" {$plan = match($day) {
  "sat", "sun" => "Rest",
  "fri" => "Nearly there",
  default => "Work",
};}
			{`switch` does both. It has no `break` to forget, and it returns a value:}
			try {day: "sun"}
			try {plan: switch/default day [
	"sat" "sun" ["Rest"]
	"fri"       ["Nearly there"]
]["Work"]}

		step "And, or, not"
			in "PHP" {if ($age > 12 && $age < 18) ...
if ($day == "sat" || $day == "sun") ...
if (!($age > 18)) ...}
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

		step "in_array"
			in "PHP" {if (in_array($day, ["sat", "sun"])) {
  echo "Week-end";
}}
			{A value that was found is true, so `find` is enough:}
			try {day: "sun"}
			try {if find ["sat" "sun"] day [
	print "Week-end"
]}

		step "Default values"
			in "PHP" {$name = $_GET["name"] ?? "Nobody";
$name = $nickname ?: "Nobody";}
			{`any` returns the first value that is not `none` or `false`:}
			try {request: #[page: 2]}
			try {any [request/name "Nobody"]}
			try {any [request/page 1]}
			{Zero and the empty text are true, so they are kept.}
	]

	lesson "Loops" "for, while, foreach, break and continue" [
		step "for"
			in "PHP" {for ($i = 1; $i <= 3; $i++) {
  echo $i;
}}
			try {repeat i 3 [print i]}
			{You don't need the number? `loop` is enough:}
			try {loop 3 [print "Red"]}
			{Another start or another step is a simple calculation:}
			try {repeat i 5 [print i * 10]}

		step "foreach with keys"
			in "PHP" {foreach ($names as $i => $name) {
  echo "$i $name";
}
foreach ($ages as $name => $age) ...}
			{For a list, count the elements. `names/:i` reads the one whose number is in `i`:}
			try {names: ["Nina" "Bob"]}
			try {repeat i length? names [
	print [i names/:i]
]}
			{For keys and values, `foreach` takes two words:}
			try {ages: #["Nina" 32 "Bob" 45]}
			try {foreach [name age] ages [
	print [name "is" age]
]}

		step "while"
			in "PHP" {while ($n > 1) {
  $n = $n / 2;
}
do {
  $dice = rand(1, 6);
} while ($dice != 6);}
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
			in "PHP" {foreach ($numbers as $n) {
  if ($n < 0) continue;
  if ($n > 10) break;
  echo $n;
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

		step "break 2"
			in "PHP" {foreach ($grid as $row)
  foreach ($row as $n)
    if ($n > 5) break 2;}
			{Red does not count the loops. `throw` leaves everything up to `catch`, with a value:}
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

	lesson "Functions" "Scope, defaults, references and results" [
		step "Local and global"
			in "PHP" {function add_point() {
  global $score;
  $bonus = 2;
  $score += $bonus;
}}
			{With `function`, a word that receives a value is local, and `/extern` lists the ones of the program:}
			code {Red [Title: "Local words"]

score: 0

add-points: function [/extern score][
	bonus: 2
	score: score + bonus
]

add-points
add-points
print ["Score:" score]
}
			try {value? 'bonus}
			{With `func`, it is the opposite: such a word belongs to the program, unless you put it after `/local`.}

		step "Default values"
			in "PHP" {function greet($name, $times = 1) ...
greet("Nina");
greet("Bob", times: 3);}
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

		step "Arrays by reference"
			in "PHP" {function add_item(array &$list, $item) {
  $list[] = $item;
}}
			{A block or a text is never copied when a function receives it, so there is no `&` to write:}
			try {add-item: func [list [block!] item][
	append list item
]}
			try {basket: ["tea"]}
			try {add-item basket "milk"}
			try {basket}

		step "Any number of arguments"
			in "PHP" {function mean(...$numbers) {
  return array_sum($numbers)
    / count($numbers);
}
mean(12, 15, 9);}
			{A block holds as many values as you like:}
			try {mean: func [numbers [block!]][
	(sum numbers) / length? numbers
]}
			try {mean [12 15 9]}
			{The values of a block are not evaluated before you ask for it with `reduce`:}
			try {mean [6 + 6 15 9]}
			try {mean reduce [6 + 6 15 9]}

		step "Several results"
			in "PHP" {function limits(array $numbers) {
  return [min($numbers), max($numbers)];
}
[$low, $high] = limits([8, 3, 12]);}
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

	lesson "Functions as values" "Callbacks, closures and static" [
		step "Callbacks"
			in "PHP" {function twice(callable $f, $n) {
  return $f($f($n));
}
twice("triple", 2)    // 18}
			{A word calls its function. With a colon *before* the word, you get the function itself, not only its name:}
			try {triple: func [n][n * 3]}
			try {triple 2}
			try {:triple}
			try {twice: func [f [function!] n][f f n]}
			try {twice :triple 2}

		step "Without a name"
			in "PHP" {usort($names,
  fn($a, $b) => strlen($a) <=> strlen($b));}
			{This function tells `sort` whether `a` comes before `b`:}
			try {sort/compare ["Nina" "Bob" "Alexander"]
	func [a b][(length? a) < length? b]}
			{In many cases, a block replaces the callback. This is what `foreach` and the actions of a window do.}

		step "static"
			in "PHP" {function take_ticket() {
  static $count = 0;
  return ++$count;
}}
			{The brackets of your code are a value that stays the same from one call to the next. This is a trap for a list, but
				also a way to remember something:}
			try {take-ticket: func [/local memory][
	memory: [count 0]
	memory/count: memory/count + 1
]}
			try {take-ticket}
			try {take-ticket}
			{Look at the function now. Its own code has changed:}
			try {:take-ticket}

		step "Closures"
			in "PHP" {function make_counter() {
  $count = 0;
  return function () use (&$count) {
    return ++$count;
  };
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

		step "Recursion"
			in "PHP" {function factorial($n) {
  return $n < 2 ? 1
    : $n * factorial($n - 1);
}}
			try {factorial: func [n [integer!]][
	either n < 2 [1][n * factorial n - 1]
]}
			try {factorial 10}
			{The argument of `factorial` is `n - 1`: a function takes the operators that follow it.}
	]

	lesson "Lists" "Add, remove, slice, sort and merge" [
		step "Add and remove"
			in "PHP" {$list[] = "tea";
array_pop($list);
array_unshift($list, "milk");
array_shift($list);}
			try {list: ["bread" "jam"]}
			try {append list "tea"}
			try {take/last list}
			{`insert` returns the place after the new value. The list itself has changed:}
			try {insert list "milk"}
			try {list}
			try {take list}

		step "Read and write"
			in "PHP" {$list[0] = "cake";
end($list)
$list[$i]
$list[50]      // a warning, and null}
			try {list: ["bread" "jam" "tea"]}
			try {list/1: "cake"}
			try {last list}
			{A colon reads the number in a word:}
			try {i: 2}
			try {list/:i}
			{A place that does not exist gives `none`:}
			try {list/50}

		step "Slices"
			in "PHP" {array_slice($letters, 1, 2)
array_splice($letters, 1, 2);
array_merge($a, $b)}
			{Go to a place with `at`, then copy or remove a part:}
			try {letters: [a b c d e]}
			try {copy/part at letters 2 2}
			try {remove/part at letters 2 2}
			try {letters}
			{`append` adds the values of a block. With `/only`, it adds the block itself:}
			try {append [1 2] [3 4]}
			try {append/only [1 2] [3 4]}

		step "Sort"
			in "PHP" {sort($prices);
rsort($prices);
array_reverse($prices)}
			{As in PHP, `sort` changes the list. Copy it to keep the first one:}
			try {prices: [12 5 30 8]}
			try {sort copy prices}
			try {sort/reverse copy prices}
			try {prices}
			{There is one function to sort, with options, instead of twelve functions. `/skip` keeps the pairs together:}
			try {sort/skip ["Zoe" 28 "Bob" 45] 2}

		step "Unique values and ranges"
			in "PHP" {array_unique([3, 1, 3])
array_intersect($a, $b)
array_diff($a, $b)
range(1, 5)}
			try {unique [3 1 3 2 1]}
			try {intersect [1 2 3] [2 3 4]}
			try {exclude [1 2 3] [2]}
			try {union [1 2 3] [2 3 4]}
			try {collect [repeat i 5 [keep i]]}
	]

	lesson "array_map and the others" "One function to make any list" [
		step "Map and filter"
			in "PHP" {array_map(fn($p) => $p * 2, $prices)
array_filter($prices, fn($p) => $p > 10)}
			{`collect` returns a block with all the values that `keep` receives:}
			try {prices: [12 5 30 8]}
			try {collect [
	foreach p prices [keep p * 2]
]}
			try {collect [
	foreach p prices [if p > 10 [keep p]]
]}
			{So both fit in one loop, and there is no order of arguments to remember.}

		step "Remove some values"
			in "PHP" {$prices = array_values(
  array_filter($prices, fn($p) => $p > 9));}
			{`remove-each` takes them out of the list itself:}
			try {prices: [12 5 30 8]}
			try {remove-each p prices [p < 10]}
			try {prices}

		step "Sum and reduce"
			in "PHP" {array_sum($prices) / count($prices)
array_reduce($list, fn($x, $y) => $x*$y, 1)}
			try {sum [12 5 30 8]}
			try {average [12 5 30 8]}
			{For the other calculations, a loop says what it does:}
			try {product: 1}
			try {foreach n [2 3 4] [
	product: product * n
]}

		step "Rows of data"
			in "PHP" {array_column($users, "name")}
			code {Red [Title: "Rows"]

users: [
	#[name: "Nina" age: 32]
	#[name: "Bob" age: 45]
	#[name: "Zoe" age: 28]
]

names: collect [
	foreach user users [keep user/name]
]
probe names

foreach user users [
	if user/age > 30 [print [user/name "is" user/age]]
]
}
			task {Print the names in the alphabetical order.}
	]

	lesson "Keys and values" "Associative arrays, counts and sorting" [
		step "Read, write, remove"
			in "PHP" {$user = ["name" => "Nina", "age" => 32];
isset($user["town"])
array_keys($user)
unset($user["age"]);}
			try {user: #[name: "Nina" age: 32]}
			try {user/town: "Oslo"}
			try {keys-of user}
			try {values-of user}
			try {if user/age [print "It has an age"]}
			try {remove/key user 'age}
			{A key that does not exist gives `none`, without a warning:}
			try {user/age}

		step "Any key"
			in "PHP" {$ages["Nina"] = 32;
$ages[$who]
count($ages)}
			{A key can be a text, a number, a date... `put` and `select` accept them all:}
			try {ages: #["Nina" 32]}
			try {put ages "Bob" 45}
			try {select ages "Bob"}
			{In a path, a colon reads the key in a word:}
			try {who: "Nina"}
			try {ages/:who}
			try {length? ages}

		step "Count and sort"
			in "PHP" {$counts = array_count_values($words);
arsort($counts);}
			{Convert a map to a block to sort it. Here, each pair has 2 values, and the second one decides:}
			code {Red [Title: "Count words"]

words: split "red is small and red is fast" " "
counts: make map! 10

foreach word words [
	counts/:word: 1 + any [counts/:word 0]
]

pairs: sort/skip/compare/reverse to block! counts 2 2

foreach [word count] pairs [
	print [count "x" word]
]
}

		step "Arrays in arrays"
			in "PHP" {$team["Nina"]["tags"][] = "admin";
$grid[1][0]}
			{A path can be as long as you need:}
			try {team: #[
	nina: #[age: 32 tags: ["author"]]
	bob:  #[age: 45 tags: []]
]}
			try {append team/nina/tags "admin"}
			try {team/nina/tags/2}
			try {grid: [[1 2] [3 4]]}
			try {grid/2/1}

		step "Copies"
			in "PHP" {$twin = $user;       // a copy
$twin["age"] = 33;}
			{PHP copies the array for you. In Red, you ask for it. `extend` adds several values at once:}
			try {user: #[name: "Nina" age: 32]}
			try {twin: extend copy user [age: 33]}
			try {user/age}
			{`copy/deep` also copies the blocks that are inside.}
	]

	lesson "Classes" "Constructors, parent, traits and private" [
		step "Constructor"
			in "PHP" {class Account {
  public $balance = 0;
  function __construct(public $owner) {}
  function deposit($amount) {
    $this->balance += $amount;
  }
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

		step "extends and parent"
			in "PHP" {class Dog extends Animal {
  function speak() {
    parent::speak();
    echo "Woof!";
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

		step "Traits"
			in "PHP" {trait Named { public $name = "?"; }
trait Priced { public $price = 0; }
class Product { use Named, Priced; }}
			{`make` also puts two objects together:}
			try {named: object [name: "Tea"]}
			try {priced: object [
	price: $4
	tell: does [print ["Price:" price]]
]}
			try {product: make named priced}
			try {product/name}
			try {product/tell}

		step "clone"
			in "PHP" {$twin = clone $user;
$twin->name = "Nora";
get_object_vars($user)}
			{As in PHP, an object with two names is still one object. `copy` makes another one:}
			try {user: object [name: "Nina" age: 32]}
			try {twin: copy user}
			try {twin/name: "Nora"}
			try {user/name}
			try {words-of user}
			try {if in user 'age [print "It has an age"]}

		step "private"
			in "PHP" {class Counter {
  private $count = 0;
  function next() { return ++$this->count; }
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
		step "try and catch"
			in "PHP" {try {
  $answer = intdiv(100, 0);
} catch (DivisionByZeroError $e) {
  echo "It failed: ", $e->getMessage();
} finally {
  echo "The script continues";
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
			{There is no `finally`: the code that follows is always evaluated.}
			task {Divide by 4 instead of 0, and run the script again.}

		step "The @ sign"
			in "PHP" {$notes = @file_get_contents("nothing.txt")
  ?: "Empty";}
			{`attempt` returns `none` instead of an error, and `any` gives another value:}
			try {read %nothing.txt}
			try {attempt [read %nothing.txt]}
			try {any [attempt [read %nothing.txt] "Empty"]}

		step "throw"
			in "PHP" {if ($price > $money) {
  throw new Exception("Not enough money");
}}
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

	lesson "Files" "Read, write, folders, CSV and saved values" [
		step "Read and write"
			in "PHP" {file_put_contents("notes.txt", $text);
file_put_contents("notes.txt", $more,
  FILE_APPEND);
file_get_contents("notes.txt")}
			{`%` starts the name of a file:}
			try {write %notes.txt "Learn Red^^/"}
			try {write/append %notes.txt "Draw a cat^^/"}
			try {read %notes.txt}
			{`/lines` gives a list of lines, as `file` does:}
			try {foreach line read/lines %notes.txt [
	print ["-" line]
]}

		step "Files and folders"
			in "PHP" {file_exists("draft.txt")
filesize("draft.txt")
scandir(".")
unlink("draft.txt");}
			try {write %draft.txt "Nothing yet"}
			try {exists? %draft.txt}
			try {size? %draft.txt}
			{A folder ends with a slash. `read` gives its contents:}
			try {read %./}
			try {delete %draft.txt}
			try {suffix? %photo.png}

		step "CSV"
			in "PHP" {while ($row = fgetcsv($file)) {
  echo "$row[0] is $row[1]";
}}
			{The name of the file is enough to choose the format:}
			try {write %team.csv {Nina,32
Bob,45
}}
			try {rows: load %team.csv}
			try {foreach row rows [
	print [row/1 "is" row/2]
]}
			try {save %team2.csv [["Zoe" 28] ["Al" 51]]}
			try {print read %team2.csv}

		step "serialize"
			in "PHP" {file_put_contents("todo.txt",
  serialize($list));
unserialize(file_get_contents("todo.txt"))}
			{`save` writes any value, and `load` reads it back:}
			try {save %todo.txt ["Learn Red" 25-Dec-2026]}
			try {load %todo.txt}
			{The file contains what you would type, so you can read it and change it too:}
			try {print read %todo.txt}
	]

	lesson "Dates" "date, strtotime, diff and sleep" [
		step "A date is a value"
			in "PHP" {$day = new DateTime("2026-12-25");
$day->format("n")     // "12"
$day->format("N")     // "5"
date("Y-m-d")}
			try {day: 25-Dec-2026}
			try {day/month}
			try {day/weekday}
			try {now}
			try {now/date}

		step "Calculate"
			in "PHP" {strtotime("+10 days")
$a->diff($b)->days
$day->modify("+1 month")}
			{A number of days is a number:}
			try {day: 25-Dec-2026}
			try {day + 10}
			try {day - 1-Jan-2026}
			{Each part can change. If a month is too great, the year follows:}
			try {day/month: day/month + 1}
			try {day}
			{Between two dates with their hours, use `difference`:}
			try {difference 25-Dec-2026/18:00
	24-Dec-2026/9:30}

		step "Show a date"
			in "PHP" {$day->format("d/m/Y")
$day->format("l j F")}
			{Take the parts that you need:}
			try {day: 5-Mar-2026}
			try {rejoin [day/day "/" day/month "/" day/year]}
			try {print [
	pick system/locale/days day/weekday
	day/day
	pick system/locale/months day/month
]}

		step "time and sleep"
			in "PHP" {$start = microtime(true);
sleep(2);
echo microtime(true) - $start;}
			try {start: now/time/precise}
			try {wait 2 print now/time/precise - start}
			{The number of seconds of Unix is a conversion:}
			try {to integer! now}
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

	lesson "JSON, addresses and codes" "The tools of the web" [
		step "json_encode"
			in "PHP" {json_encode($user, JSON_PRETTY_PRINT)
json_decode($text, true)}
			try {user: #[name: "Nina" tags: ["a" "b"]]}
			try {to-json user}
			try {print to-json/pretty user "  "}
			try {load-json {{"name": "Bob", "age": 45}}}
			{Or let the name of the file choose the format:}
			try {save %user.json user}
			try {load %user.json}

		step "Addresses"
			in "PHP" {parse_url($address)["host"]
urlencode("tea & milk")}
			{A web address is a type of value. `decode-url` gives its parts:}
			try {page: decode-url
	https://red-lang.org/a.html?year=2026}
			try {page/host}
			try {page/query}
			try {enhex "tea & milk"}
			try {dehex "tea%20%26%20milk"}

		step "htmlspecialchars"
			in "PHP" {htmlspecialchars("1 < 2 & 3")}
			{A rule for `parse` changes each sign once, from the start to the end:}
			code {Red [Title: "Safe text for a page"]

escape-html: function [text [string!]][
	text: copy text
	parse text [
		any [
			  change "&" "&amp;"
			| change "<" "&lt;"
			| change ">" "&gt;"
			| skip
		]
	]
	text
]

print escape-html "1 < 2 & 3 > 2"
}

		step "md5 and base64"
			in "PHP" {hash("sha256", "Red")
base64_encode("Red")
base64_decode("UmVk")}
			try {checksum "Red" 'SHA256}
			{This result is a `binary!`, a series of bytes. These functions change its notation:}
			try {enbase "Red"}
			try {to string! debase "UmVk"}
	]

	lesson "Regular expressions" "preg_match and the others, in words" [
		step "preg_match"
			in "PHP" {preg_match('/^^\d{4}-\d\d$/', "2026-12")}
			{A `charset` is a set of characters, like `\d` or `[a-z]`. A rule for `parse` is a block, with numbers for the
				repetitions:}
			try {digit: charset "0123456789"}
			try {parse "2026-12" [4 digit "-" 2 digit]}
			try {parse "2026-1" [4 digit "-" 2 digit]}
			{The rule must describe the whole text, as with `^^` and `$`. For the rest, add `to end`:}
			try {parse "2026-12-25" [4 digit to end]}

		step "Repetitions and choices"
			in "PHP" {'/^^(\+\d+ )?\d+( \d+)*$/'}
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
			in "PHP" {preg_match('/(.+)@(.+)/', $address, $m);
[, $name, $host] = $m;}
			{`copy` gives a part of the text to a word:}
			try {parse "nina@example.com" [
	copy name to "@" skip
	copy host to end
]}
			try {print [name "at" host]}
			{`to` goes to a place. `skip` jumps over one character.}

		step "Search and replace"
			in "PHP" {preg_match_all('/\d+/', $phrase, $m);
preg_replace('/\d+/', "many", $phrase)}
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

	lesson "Forms" "From input and $_POST to a window" [
		step "Fields"
			in "HTML and PHP" {<input name="email">
<button>Send</button>
<?php echo $_POST["email"]; ?>}
			{There is no request: the action of the button reads the field directly.}
			code {Red [Title: "Form" Needs: View]

view [
	title "Newsletter"
	below
	email: field 240 hint "Your address"
	button "Send" [
		answer/text: rejoin ["Sent to " email/text]
	]
	answer: text 240
]
}
			{While the window is open, the console can see and change everything:}
			try {email/text: "nina@example.com"}

		step "Choices"
			in "HTML" {<select><option>Oslo</option></select>
<input type="checkbox">
<input type="radio" name="size">}
			{Each kind of input is a word. `data` is true when a box is checked:}
			code {Red [Title: "Order" Needs: View]

view [
	title "Order"
	below
	town: drop-list 200 data ["Oslo" "Paris" "Rome"]
		select 1
	gift: check "This is a gift"
	panel [
		origin 0x0
		radio "Small" data on
		large: radio "Large"
	]
	button "Order" [
		print ["Town:" pick town/data town/selected]
		if gift/data [print "With a ribbon"]
		print either large/data ["Large"]["Small"]
	]
]
}

		step "Validation"
			in "PHP" {if (!filter_var($_POST["age"],
    FILTER_VALIDATE_INT)) {
  $error = "A number, please";
}}
			{The field `data` of an input holds its text already converted to a value of Red. So it says whether this is a
				number:}
			code {Red [Title: "Validation" Needs: View]

view [
	title "Validation"
	below
	age: field 200 hint "Your age"
	button "Check" [
		message/text: case [
			not integer? age/data ["A number, please"]
			age/data < 18         ["Too young"]
			true                  ["Welcome!"]
		]
	]
	message: text 200 font-color crimson
]
}
			task {Refuse an age greater than 120.}

		step "Sessions"
			in "PHP" {session_start();
$_SESSION["visits"] =
  ($_SESSION["visits"] ?? 0) + 1;}
			{The words of a program keep their values as long as it runs. To remember them for the next time, `save` them:}
			code {Red [Title: "Visits"]

file: %visits.txt
visits: any [attempt [load file] 0]
visits: visits + 1
save file visits

print ["Visit number" visits]
}
			task {Run the script several times.}
	]

	lesson "Several files" "include, namespaces and packages" [
		step "include"
			in "PHP" {// tools.php
function double($n) { return $n * 2; }
// main.php
require "tools.php";}
			{A Red file has a header, and `do` evaluates it. All the words that it defines are then yours:}
			try {write %tools.red {
	Red []
	double: func [n][n * 2]
}}
			try {do %tools.red}
			try {double 21}

		step "Namespaces"
			in "PHP" {namespace Shapes;
\Shapes\measure_square(4);}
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

		step "Extensions and packages"
			in "php.ini and Composer" {extension=gd
extension=curl
extension=mbstring
composer require ...}
			{Dates, exact prices, windows, drawings, images, JSON, CSV, compression: all this is in Red itself, in one small
				file. Ask for the list of the functions with a part of their name:}
			try {? json}
			try {? csv}
			{So the scripts of Try Red have no dependency at all.}
	]

	lesson "What you gain" "Templates, applications and texts, without a server" [
		step "A template is a dialect"
			in "PHP" {<?php foreach ($names as $n): ?>
  <li><?= $n ?></li>
<?php endforeach ?>}
			{A PHP page mixes two languages. In Red, you can write HTML as a block, and translate it with one function:}
			code {Red [Title: "HTML dialect"]

to-html: func [spec /local html tag body][
	html: copy ""
	parse spec [
		any [
			set tag word! set body [string! | block!] (
				if block? body [body: to-html body]
				repend html [
					"<" tag ">" body "</" tag ">"
				]
			)
		]
	]
	html
]

names: ["Nina" "Bob" "Zoe"]
items: collect [
	foreach name names [keep reduce ['li name]]
]

print to-html compose/deep [h1 "Team" ul [(items)]]
}
			task {Add `p "Welcome!"` after the title. Any tag works, since the dialect accepts any word.}

		step "An application without a server"
			{No server, no request and no session. The form, its actions and its data are in the same script:}
			code {Red [Title: "Guest book" Needs: View]

file: %guests.txt
unless exists? file [write file ""]

view/flags [
	title "Guest book"
	below
	name: field 280 hint "Your name"
	button "Sign" [
		write/append/lines file name/text
		clear name/text
		book/text: read file
	]
	book: area 280x160
		react [face/size: face/parent/size - 20x86]
	do [book/text: read file]
] 'resize
}
			#either config/OS = 'Web [
				{Sign the book, close the window, and run the script again: the names are still there. In this page, your
					browser keeps the file.}
			][
				{Sign the book, close the window, and run the script again: the names are still there.}
			]
			try {read/lines %guests.txt}

		step "Rules instead of regular expressions"
			in "PHP" {preg_match_all('/\d{3}-\d{4}/', $text, $m);}
			{`parse` compares a text with a rule that you can read:}
			code {Red [Title: "Phone numbers"]

digit: charset "0123456789"
phone: [3 digit "-" 4 digit]

letter: "Call 555-1234, or 555-9876 in the evening."

phones: parse letter [
	collect any [keep phone | skip]
]

foreach number phones [print ["Found:" number]]
}
			{The tour has a whole chapter about `parse`, which also reads blocks. It is what makes dialects so short.}

		step "Data from the web"
			in "PHP" {$text = file_get_contents($url);
$data = json_decode($text);}
			{`load` reads an address, and makes values from what it finds there:}
			try {data: load
	https://api.github.com/repos/red/red}
			try {data/description}
			try {data/stargazers_count}

		step "One file to give"
			{Red itself is one small file. Its compiler makes one executable file from your script, with its windows:}
			in "Command line" {redc -r guest-book.red}
			{You are ready for the tour. Its first chapter will be easy, and the second one starts with the heart of Red:
				code is data.}
	]
]
