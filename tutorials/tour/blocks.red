Red [
	Title: "The tour, chapter: Blocks"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter blocks "Blocks" "The heart of Red"

	lesson "Code is data" "Blocks, the idea behind everything else" [
		step "Blocks"
			{Square brackets make a *block*: a series of values with spaces between them. Red does not evaluate what is
				inside.}
			try {[1 + 2]}
			try {length? [1 + 2]}
			{This block contains three values: the number `1`, the word `+` and the number `2`. To evaluate it, ask
				for it:}
			try {do [1 + 2]}

		step "A block is a list"
			try {fruits: [apple pear cherry]}
			try {first fruits}
			try {append fruits 'plum}
			try {foreach fruit fruits [
	print ["I like the" fruit]
]}
			{Look at the last line. `foreach` is not a special syntax. It is a function, and its last argument is a
				block. The same is true for `if`, `loop` or `while`.}

		step "A block is a program"
			{So a program can change some code before it evaluates it, as it would change any list.}
			try {code: [10 + 5]}
			try {do code}
			try {code/2: '*}
			try {do code}
			{There is no special tool for this. Code has always been a list.}
			task {Add `- 8` at the end of the code with `append code [- 8]`, then evaluate it again.}

		step "A block is a record"
			{With words between the values, a block becomes structured data.}
			try {person: [name "Nina" age 32 town "Oslo"]}
			try {person/town}
			try {person/age: 33}
			{Red files contain the same notation. You need no other format to keep data.}
			try {save %person.txt person}
			try {print read %person.txt}
			try {select load %person.txt 'age}

		step "Blocks as templates"
			{`compose` copies a block, and evaluates only what is in parentheses.}
			try {compose [two and two are (2 + 2)]}
			{`collect` gathers values. With both, code writes code:}
			try {collect [
	repeat n 3 [
		keep compose [button (form n)]
	]
]}
			{Remember this last result: `view` would make a window with three buttons from it.}

		step "Dialects"
			{Here is the idea behind Red. A block is only data, so each function can decide what its block *means*.}
			{A function that reads a block in its own way defines a small language: a *dialect*. Red comes with
				several of them, for windows, for drawings, for texts... You can also make your own ones.}
			try {view [
	text "This is not ordinary code"
	button "Close" [unview]
]}
			{`text` and `button` are not functions. They mean something to `view`, and only there.}
			task {Open a window with another button. Its action could be `[print "Hello"]`.}
	]

	lesson "Walk in a series" "Positions: next, back, skip, head and tail" [
		step "A list and a position"
			{A word does not only hold a list. It holds a *position* in the list, which is the start of it for now:}
			try {days: [mon tue wed thu fri sat sun]}
			try {first days}
			{`next` gives the position after this one, and `skip` a position further. You see the list from there:}
			try {next days}
			try {weekend: skip days 5}
			try {first weekend}
			{The list itself is the same as before:}
			try {days}

		step "Texts too"
			{Blocks, texts, files, images and binary data all work in this way. Red calls them *series*, and the same
				functions work with all of them.}
			try {skip "Learn Red" 6}
			try {next "Red"}
			{Now you know why `find` gives the rest of the list. It gives a position, so you can go on from there:}
			try {days: [mon tue wed thu fri sat sun]}
			try {find days 'fri}
			try {index? find days 'fri}
			try {first next find days 'fri}

		step "Go back"
			{A position still knows what is before it:}
			try {here: find [mon tue wed thu fri] 'thu}
			try {back here}
			try {head here}
			{The end is a position as well, just after the last value:}
			try {tail here}
			try {back tail here}
			try {tail? tail here}

		step "Walk"
			{`forall` moves a word through a series. In its block, this word is the position, so you can look at the
				neighbors:}
			code {Red [Title: "Temperatures"]

degrees: [12 14 13 17 21 20]

forall degrees [
	unless head? degrees [
		gap: degrees/1 - degrees/-1
		word: either gap > 0 ["warmer"]["colder"]
		print [degrees/1 word]
	]
]
}
			{`degrees/1` is the value at the position, and `degrees/-1` is the one before.}
			task {Print the difference too. Then find the warmest day: the word `max` can help.}

		step "A window that walks"
			{Two buttons move the word `here` in a list of colors, one step at a time:}
			code {Red [Title: "Colors" Needs: View]

here: [red orange gold leaf teal blue purple]

show-color: does [
	sample/color: get here/1
	label/text: form here/1
]

view [
	title "Colors"
	button "<" [
		unless head? here [here: back here]
		show-color
	]
	label: text 100 center "red"
	button ">" [
		unless tail? next here [here: next here]
		show-color
	]
	return
	sample: base 260x120 red
]
}
			{There is no counter, and no length to compare it with. The position is enough.}
			task {Add two buttons, to go to the first color and to the last one: `head here` and `back tail here`.}
	]

	lesson "Change a series" "Add, remove, replace, shuffle" [
		step "Add"
			try {shopping: [tea milk]}
			try {append shopping 'sugar}
			{`insert` adds a value at a position: at the start, or before something that you have found.}
			try {insert shopping 'coffee}
			try {insert find shopping 'milk 'honey}
			{The result is the position after the new value. The whole list is there too:}
			try {shopping}
			{`append` takes the values out of a block. With `/only`, the block stays a block:}
			try {append [1 2] [3 4]}
			try {append/only [1 2] [3 4]}

		step "Remove"
			{`remove` deletes the value at a position. `take` also removes it, but it gives it to you.}
			try {shopping: [coffee tea honey milk sugar]}
			try {remove find shopping 'honey}
			try {take shopping}
			try {take/last shopping}
			try {shopping}
			{So any block can be a queue, with `append` and `take`, or a stack, with `append` and `take/last`.}

		step "Remove many"
			{`remove-each` looks at each value, and removes it if the last value of the block is true:}
			try {numbers: [3 18 12 5 20 1]}
			try {remove-each n numbers [n > 10]}
			try {clear numbers}
			{It works with letters too. Take the vowels away, and see if you can still read:}
			try {message: "a short message for you"}
			try {remove-each c message [find "aeiou" c]}

		step "Replace"
			{A path followed by a colon replaces one value. `change` does it at a position, and `replace` looks for the
				value first.}
			try {seats: [free free free free]}
			try {seats/2: 'taken}
			try {change find seats 'free 'broken}
			try {seats}
			try {replace/all seats 'free 'open}
			{And once more, texts are series:}
			try {word: "Bed"}
			try {word/1: #"R"}
			try {word}

		step "A deck of cards"
			{Two loops make the 52 cards, `random` shuffles them, and `take` deals them:}
			code {Red [Title: "Cards"]

random/seed now/time/precise

deck: collect [
	foreach suit [♠ ♥ ♦ ♣][
		foreach rank [A K Q J 10 9 8 7 6 5 4 3 2][
			keep rejoin [rank suit]
		]
	]
]

random deck

print ["Your hand:" take/part deck 5]
print [length? deck "cards left"]
}
			task {Deal a second hand of five cards. Then put the last card of the deck on the table.}
	]

	lesson "Find things" "By value, by name, or by type" [
		step "By value"
			{You know `find`: it gives a position, or `none`. Together with `copy/part`, it cuts exactly where you
				want:}
			try {address: "nina@example.com"}
			try {copy/part address find address "@"}
			try {find/tail address "@"}
			{`copy/part` accepts a number of values, or a position where it must stop. `/tail` goes after what it has
				found.}
			try {find/last "red/view/draw" "/"}

		step "By name"
			{`select` finds a value, and gives the next one. A block with names and values is all it needs:}
			try {prices: [apple $2 pear $3 melon $5]}
			try {select prices 'pear}
			{For words, a path does the same. If another word holds the name, put a colon before it:}
			try {prices/melon}
			try {fruit: 'apple}
			try {prices/:fruit}
			{What is not there gives `none`, so `any` can bring another answer:}
			try {any [prices/kiwi "not today"]}

		step "By type"
			{A type is a value too. `find` accepts it, and then looks for the first value of this type:}
			try {data: [apple 12 "pear" $3.50 10:30]}
			try {find data string!}
			try {first find data money!}
			{And `foreach` can sort out the rest:}
			try {foreach value data [
	if number? value [print value]
]}

		step "A dictionary"
			{Type the first letters of an English word. The list shows all the words that start with them:}
			code {Red [Title: "Dictionary" Needs: View]

words: [
	"apple"  "pomme"     "apricot" "abricot"
	"bread"  "pain"      "butter"  "beurre"
	"cheese" "fromage"   "cherry"  "cerise"
	"tea"    "thé"       "water"   "eau"
]

show-words: does [
	clear list/data
	foreach [english french] words [
		if any [
			empty? letters/text
			find/match english letters/text
		][
			append list/data rejoin [english ": " french]
		]
	]
]

view/flags [
	title "Dictionary"
	on-resize [list/size: face/size - 20x53]
	below
	letters: field 260 hint "First letters" on-change [
		show-words
	]
	list: text-list 260x160 data []
	do [show-words]
] 'resize
}
			{`find/match` succeeds only at the very start of a text. All the search is in this one line.}
			{The window has the flag `resize`: give it another size, and `on-resize` gives the new size to the list.}
			task {Search in French too: add another line to the conditions.}
	]

	lesson "Sort and compare" "Order, doubles, and what two lists share" [
		step "Put in order"
			{`sort` works with everything that has an order: numbers, texts, dates, times...}
			try {sort [12 3 45 7]}
			try {sort/reverse [12:30 8:15 17:00]}
			try {sort ["pear" "Apple" "fig"]}
			{It changes the list itself. To keep the first order, sort a copy:}
			try {word: "strawberry"}
			try {sort copy word}
			try {word}

		step "Sort records"
			{Here, a record is made of two values. `/skip` gives its length, and `/compare` the column to look at.}
			try {team: ["Nina" 32 "Zoe" 28 "Bob" 45]}
			try {sort/skip team 2}
			try {sort/skip/compare team 2 2}

		step "Your own order"
			{`/compare` also accepts a function. It receives two values, and says if they are in the right order.
				Here, the shortest word comes first:}
			try {sort/compare ["melon" "fig" "pear"] func [
	a b
][
	(length? a) < length? b
]}

		step "Lists as sets"
			{What do Nina and Bob both like? And together?}
			try {nina: [jazz rock opera]}
			try {bob: [rock folk jazz]}
			try {intersect nina bob}
			try {union nina bob}
			try {exclude nina bob}
			{`unique` removes the doubles, in a text as well:}
			try {unique "mississippi"}

		step "Anagrams"
			{Two words are anagrams when they have the same letters. Sort the letters, and you only have to compare:}
			code {Red [Title: "Anagrams"]

words: [
	"listen" "earth" "stone" "heart" "silent"
	"notes" "enlist" "onset" "red"
]

groups: make map! 10

foreach word words [
	key: sort copy word
	unless groups/:key [groups/:key: make block! 4]
	append groups/:key word
]

foreach group values-of groups [print group]
}
			{The sorted letters are the key of a map. This is the subject of the next lesson.}
			task {Print only the groups with several words.}
	]

	lesson "Records and maps" "Names and values, in blocks or maps" [
		step "A map"
			{A *map* holds keys and their values. A key is there only once, and finding it is very fast, even among
				thousands of others.}
			try {ages: #["Nina" 32 "Bob" 45]}
			try {select ages "Nina"}
			try {put ages "Zoe" 28}
			try {ages}
			try {length? ages}

		step "Words as keys"
			{When the keys are words, paths work, as they do with blocks:}
			try {city: #[name: "Oslo" people: 717'000]}
			try {city/name}
			try {city/river: "Akerselva"}
			try {keys-of city}
			try {city/mountain}
			try {remove/key city 'river}

		step "Walk in a map"
			{`foreach` takes the keys and the values, two by two:}
			try {ages: #["Nina" 32 "Bob" 45 "Zoe" 28]}
			try {foreach [name age] ages [
	print [name "is" age]
]}
			{A key can also be in a word. Put a colon before this word:}
			try {person: "Zoe"}
			try {ages/:person: ages/:person + 1}

		step "Count the words"
			{How many times is each word in this text? The map counts, and the console draws:}
			code {Red [Title: "Word count"]

story: {the cat sees the dog
the dog sees the cat and the bird
the bird sees the dog and sings}

counts: make map! 20

foreach word split story charset " ^^/" [
	counts/:word: 1 + any [counts/:word 0]
]

foreach [word count] counts [
	print [pad word 6 append/dup copy "" "█" count]
]
}
			{At the first time, `counts/:word` is `none`. Then `any` gives 0 instead.}
			task {Count the letters instead of the words: replace `split story charset " ^^/"` with `story`.}

		step "Block or map?"
			{Take a *block* when the order matters, when the same name comes several times, or when it is code. Take
				a *map* when you search by key in a lot of data.}
			{Going from one to the other is easy:}
			try {map: make map! [apple $2 pear $3]}
			try {map/pear}
			try {to block! map}
	]

	lesson "Copies and shares" "When two words hold the same list" [
		step "One list, two words"
			{Read the four lines first. What will the last one show?}
			try {mine: [tea milk]}
			try {yours: mine}
			try {append yours 'sugar}
			try {mine}
			{The second line does not copy anything. There is one list, and two words hold it. If you want another
				list, you have to ask for it.}
			try {same? mine yours}

		step "Ask for a copy"
			try {mine: [tea milk]}
			try {yours: copy mine}
			try {append yours 'cookies}
			try {mine}
			{Now there are two lists. If there are blocks *in* the block, `copy/deep` copies them too:}
			try {boxes: [1 [2 3]]}
			try {other: copy/deep boxes}
			try {append other/2 4}
			try {boxes}
			{Numbers, dates, colors or words are simple values. The question never comes up for them.}

		step "The trap"
			{A block written in a function is a part of this function. If the function adds something to it, it stays
				there:}
			code {Red [Title: "Trap"]

make-list: func [value][
	list: []
	loop 3 [append list value]
	list
]

probe make-list 1
probe make-list 2
}
			{The second list should contain only 2. Everybody falls into this trap once, and now it is your turn.}
			task {Correct the function: `list: copy []`. Then `list: make block! 3`, which also makes a new block.}

		step "Sharing is useful"
			{A window does not copy the text that you give it either. So if you change this text, what will the window
				show?}
			code {Red [Title: "Shared text" Needs: View]

message: "Hello"

view [
	title "Shared text"
	text 300x40 message font-size 16
]
}
			try {append message " from the console"}
			try {uppercase message}
			try {remove/part message 6}
			{Your list, your text and your window can be one and the same thing. Many programs become shorter with this
				idea.}
	]

	lesson "Build blocks" "Templates, lists, and values from texts" [
		step "Reduce"
			{A block stays as it is until something evaluates it. `reduce` evaluates each expression inside, and
				makes a new block with the results:}
			try {price: $20}
			try {[price price * 3]}
			try {reduce [price price * 3]}
			try {reduce [now/date 'total price]}
			{`print` and `rejoin` do the same with their block.}

		step "Compose"
			{When most of the block is ready, evaluate only what is in parentheses:}
			try {price: $2}
			try {compose [one apple costs (price)]}
			{A block brings its values, or itself with `/only`:}
			try {compose [numbers: ([1 2 3])]}
			try {compose/only [numbers: ([1 2 3])]}
			{And `/deep` looks inside the other blocks too:}
			try {compose/deep [button [print (price)]]}

		step "Collect"
			{`collect` gives you a word, `keep`, and gathers everything that this word receives:}
			try {collect [
	repeat n 10 [
		if odd? n [keep n * n]
	]
]}
			{In other languages, you would need a function to filter a list, and another one to transform it. Here,
				any code can do it.}

		step "From a text to values"
			{`load` turns a text into a block of values, and `mold` does the opposite. Red reads your scripts in
				this way too.}
			try {values: load "10:30 $20 red"}
			try {type? values/1}
			try {type? values/3}
			try {mold values}
			{A text can also contain some code:}
			try {do "1 + 2 * 3"}

		step "A menu for a cafe"
			{The list of the drinks is data. `compose/deep` makes a button for each one, with its price inside its
				action:}
			code {Red [Title: "Cafe" Needs: View]

drinks: [coffee $3  tea $2  juice $4  cocoa $5]
total: $0

view collect [
	keep [title "Cafe" below]
	foreach [drink price] drinks [
		keep compose/deep [
			button 200 (rejoin [drink "  " price]) [
				total: total + (price)
				bill/text: form total
			]
		]
	]
	keep [bill: text 200x40 center font-size 20 "$0.00"]
]
}
			task {Add a drink to the list. Then add a button that puts the total back to `$0`.}
	]
]
