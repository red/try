Red [
	Title: "The tour, chapter: First steps"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter steps "First steps" "Values, words and decisions"

	lesson "Talk to Red" "Values and words, in the console" [
		step "The console answers"
			{The panel with the red `>>` is a *console*. Type a line there, press Enter, and Red answers.}
			{The boxes with a red arrow do the same: click on one to send its line to the console.}
			try {2 + 3}
			try {2 + 3 * 4}
			{Did you expect 14? Red reads from left to right, and no operator has priority over another one. That is one
				rule, instead of a table to remember. Parentheses do the rest:}
			try {2 + (3 * 4)}

		step "Values are written as they are"
			{In many languages, a date is an object to build or a text to convert. In Red, you just write it.}
			try {25-Dec-2026 + 100}
			try {now/date - 1-Jan-2000}
			{The same goes for about fifty types of values: times, colors, sizes, prices, files, web addresses...}
			try {10:30 + 0:45}
			try {$19.95 * 3}
			try {255.128.0 / 2}
			task {Red can tell you the type of any value. Try `type? 640x480`, then other values.}

		step "Words"
			{A word followed by a colon receives a value. After that, the word alone gives its value.}
			try {price: $12.50}
			try {price * 4}
			{There is nothing to declare: a word can receive any type of value. Its name can contain signs such as
				`-`, `?` or `!`.}
			try {is-hungry?: yes}
			try {print ["Hungry:" is-hungry? price]}

		step "Calls without parentheses"
			{To call a function, write its name, then its arguments. No parentheses and no commas: Red knows how many
				arguments each function takes.}
			try {uppercase "hello"}
			try {max 3 7}
			{So the result of a call can directly be the argument of another one:}
			try {print uppercase reverse "der"}

		step "Options"
			{Some functions have options, called *refinements*. They follow the name of the function, after a slash.}
			try {now}
			try {now/time}
			try {round 3.7}
			try {round/down 3.7}
			try {sort/reverse [3 1 2]}

		step "Ask for help"
			{Red documents itself. Type `?`, then a word:}
			try {? sort}
			{A part of a name is enough to search for functions:}
			try {? file}
			{The key Tab completes what you type, and the arrow keys bring back the previous lines.}
			task {Find out what `random` and `wait` do. Then make the console wait for two seconds.}
	]

	lesson "Numbers and prices" "Calculate, round, throw dice" [
		step "A calculator"
			{The console is a good calculator. An integer stays an integer as long as it can.}
			try {6 / 2}
			try {7 / 2}
			try {2 ** 10}
			{`//` gives the rest of a division. Share 17 cookies between 5 children, and there are some left:}
			try {17 // 5}
			{In a big number, put quotes between the digits. It is only there for your eyes.}
			try {3 * 1'000'000}

		step "Prices and percents"
			{A price is a type of value, with exact cents. A percentage is another one.}
			try {price: $80}
			try {price * 25%}
			try {price - (price * 25%)}
			{Add the name of the currency when you need it. Red does not mix them:}
			try {EUR$20 + EUR$5}
			try {EUR$20 + USD$5}

		step "Round"
			try {round 3.7}
			try {round/to 3.14159 0.01}
			{The option `/to` accepts any step. Some shops round to five cents:}
			try {round/to $7.38 $0.05}
			{The same function works for times. Here is the nearest quarter of an hour:}
			try {round/to 10:37 0:15}
			try {round/to now/time 0:15}

		step "Chance"
			{`random` gives a number between 1 and the one you write. Click a few times:}
			try {random 6}
			{It can also choose a value in a list, or shuffle the list:}
			try {random/only ["Heads" "Tails"]}
			try {random [1 2 3 4 5 6 7]}
			{Each time a program starts, `random` gives the same series of numbers. The option `/seed` starts another
				series. The present time is a good choice for it:}
			try {random/seed now/time/precise}

		step "Throw the dice"
			{You will learn to make windows later. For now, run this one and play with it:}
			code {Red [Title: "Dice" Needs: View]

random/seed now/time/precise

view [
	title "Dice"
	style die: text 90x90 white center font-size 48
	first-die: die "1"
	second-die: die "6"
	return
	button 190 "Throw" [
		first-die/text: form random 6
		second-die/text: form random 6
	]
]
}
			task {Add a third die to the window, and a line for it in the action of the button.}
	]

	lesson "Texts" "Join, cut, search and replace" [
		step "Write a text"
			{Quotes surround a text on one line. Braces are for longer ones: they accept several lines, and quotes.}
			try {print "Hello"}
			try {print {Roses are red,
"Red" is a language.}}
			{In a text between quotes, `^^/` means a new line:}
			try {print "One^^/Two^^/Three"}
			try {length? "strawberry"}

		step "Join"
			{`rejoin` makes one text from all the values of a block, whatever their types:}
			try {name: "Nina"}
			try {rejoin [name " is " 32 " years old"]}
			{`print` does it too, with a space between the values:}
			try {print [name "is" 32 "years old"]}
			{`append` adds something to the end of the text itself:}
			try {append name " Berg"}
			try {length? name}

		step "Cut"
			{Each character has a number, from 1. Pick one, or copy a part:}
			try {fruit: "strawberry"}
			try {fruit/1}
			try {copy/part fruit 5}
			try {copy skip fruit 5}
			{`split` cuts a text into a list, and `trim` removes the spaces around it:}
			try {split "red, green, blue" ", "}
			try {trim "   hello   "}

		step "Search and replace"
			{`find` gives the text from the place where it finds something. If there is nothing to find, it gives
				`none`.}
			try {find "Learn Red today" "Red"}
			try {find "Learn Red today" "Blue"}
			try {replace "I like tea" "tea" "coffee"}
			{Capital letters make no difference, unless you insist with a second `=`:}
			try {"RED" = "red"}
			try {"RED" == "red"}

		step "Secret messages"
			{A text is a series of characters. One character alone is written `#"A"`. Behind it is a number, so you can
				calculate with it:}
			try {to integer! #"A"}
			try {#"A" + 1}
			code {Red [Title: "Secret message"]

message: "HAL"
key: 1

foreach letter message [prin letter + key]
}
			{In a famous film, a computer has this name. What does its message say?}
			task {Write a longer message with a key of 3. How can you read it again?}
	]

	lesson "Dates and times" "Count days, hours and birthdays" [
		step "Now"
			{`now` is the present moment, and its parts have names.}
			try {now}
			try {now/date}
			try {now/time}
			try {now/year}
			try {now/weekday}
			{The last one is the number of the day in the week: 1 for Monday, 7 for Sunday.}

		step "Write a date"
			{Red understands several ways to write a date:}
			try {25-Dec-2026}
			try {2026-12-25}
			try {25/12/2026}
			{When a word holds a date, you can read its parts, and change them:}
			try {party: 25-Dec-2026}
			try {party/month}
			try {party/day: 31}
			try {party}

		step "Count the days"
			{A date plus a number is another date. A date minus a date is a number of days.}
			try {now/date + 100}
			code {Red [Title: "Birthday"]

birthday: 14-Jul-1995

next-one: birthday
next-one/year: now/year
if next-one < now/date [
	next-one/year: now/year + 1
]

print ["You were born" now/date - birthday "days ago."]
print ["Next birthday in" next-one - now/date "days."]
}
			task {Write your own birthday, and run the script. When were you 10,000 days old, or when will you be?
				Ask the console: `birthday + 10000`.}

		step "Names of the days"
			{Red knows the names of the days and of the months, as lists of texts:}
			try {system/locale/months}
			try {pick system/locale/months now/month}
			{On which day did people walk on the Moon for the first time?}
			try {landing: 20-Jul-1969}
			try {pick system/locale/days landing/weekday}
			task {On which day were you born?}

		step "Hours and minutes"
			{A time is a value too. Add times, or multiply them:}
			try {8:30 + 1:45}
			try {7:45 * 5}
			{Between two moments, `difference` gives the time instead of the days:}
			try {difference 2-Jan-2027/14:00 1-Jan-2027/9:30}
			{And `wait` makes a program wait:}
			try {wait 0:0:2 print "Two seconds later"}
	]

	lesson "Colors and sizes" "Values made for pictures" [
		step "Colors"
			{A color is three numbers with dots between them: how much red, how much green and how much blue, from 0 to
				255.}
			try {view [base 200x100 255.140.0]}
			{Many colors have a name. It is an ordinary word, which holds such a value:}
			try {gold}
			try {view [base 200x100 gold]}

		step "Mix colors"
			{Since they are values, you can calculate with them:}
			try {red + 0.140.0}
			try {white - gold}
			try {gold / 2}
			{Look at the last two, next to the original:}
			try {view/tight compose [
	base 90x90 gold
	base 90x90 (white - gold)
	base 90x90 (gold / 2)
]}

		step "Sizes and positions"
			{Two numbers with an `x` between them are a *pair*. It is a size or a position, and one operation
				changes both numbers.}
			try {640x480 / 2}
			try {100x100 + 20x5}
			try {place: 100x50}
			try {place/x: 300}
			try {place}
			{To be more precise than a pixel, write a *point*:}
			try {(1.5, 2.25) * 3}

		step "A wall of colors"
			{Two loops and some chance make a new picture each time you run this:}
			code {Red [Title: "Wall" Needs: View]

random/seed now/time/precise

view/tight collect [
	keep [title "Wall"]
	loop 6 [
		loop 9 [
			keep compose [base 45x45 (random white)]
		]
		keep 'return
	]
]
}
			{`random` works with a color, as it does with a number.}
			task {Keep only warm colors: write `random 255.120.0`. Then try `gray + random 90.90.90`.}
	]

	lesson "Words" "Names are values too" [
		step "Give a value"
			{A colon after a word gives it a value. Two words can receive the same one:}
			try {morning: evening: 9:00}
			try {evening: evening + 10:00}
			try {print [morning evening]}
			{`set` does it for a list of words:}
			try {set [width height] [640 480]}
			try {width * height}
			{A name can use the letters of any language:}
			try {température: 21}

		step "The word itself"
			{A word is a value, like a number or a text. An apostrophe before it means: this word, not what it holds.}
			try {price: $12}
			try {price}
			try {'price}
			try {type? 'price}
			{So a word can hold another word:}
			try {choice: 'price}
			try {choice}
			try {get choice}

		step "Functions are behind words"
			{`print` is a word too, and it holds a function. A colon *before* the word gives the function, without
				calling it. Now you can give it another name:}
			try {affiche: :print}
			try {affiche "Bonjour !"}
			try {si: :if}
			try {si 5 > 3 [affiche "Oui"]}
			{Red now speaks French. Even `if` is an ordinary word: this language has no reserved words.}
			task {Give new names to `loop` and `random`, in your own language, then use them.}

		step "Types"
			{Every value has a type. The word does not: it can hold a number now, and a text later.}
			try {type? 12}
			try {type? "12"}
			try {type? 12:00}
			{`to` converts a value to another type:}
			try {to integer! "12"}
			try {to string! 12:00}
			{And each type has its question:}
			try {date? 25-Dec-2026}

		step "Nothing"
			{`none` means that there is no value. A function returns it, for example, when it finds nothing:}
			try {find [apple pear] 'plum}
			try {pick [apple pear] 5}
			{A word that has never received a value is something else, and using it is an error:}
			try {banana}
			{Errors are messages for you. Read them, correct your line and go on: nothing is broken.}
			try {banana: "yellow"}
			try {banana}
	]

	lesson "Decide" "Conditions, without special syntax" [
		step "Yes or no"
			{A comparison gives `true` or `false`. You can also write `yes` and `no`, or `on` and `off`.}
			try {7 > 5}
			try {"pear" < "apple"}
			try {10:30 = 10:30:00}
			try {7 <> 5}
			{Remember that Red reads from left to right. The calculation comes first, or needs parentheses:}
			try {3 * 4 = 12}
			try {12 = (3 * 4)}

		step "If, unless, either"
			{`if` evaluates a block when a condition is true, and `unless` when it is not. `either` chooses between two
				blocks.}
			try {if now/time > 8:00 [print "Wake up!"]}
			try {age: 15}
			try {either age < 18 [
	print "Juice"
][
	print "Juice or beer"
]}
			{The three of them return the value of the block. So a decision can be a part of a calculation:}
			try {price: either age < 18 [$5][$9]}
			try {price * 3}

		step "What is false?"
			{Only two values count as false: `false` and `none`. All the others count as true, even zero.}
			try {if 0 [print "Zero is something"]}
			{This makes many conditions shorter. `find` returns a value or `none`, so its result is a condition:}
			try {message: "I like red apples"}
			try {if find message "red" [print "Found!"]}

		step "Several conditions"
			{`all` needs all the conditions of its block, `any` needs one of them.}
			try {age: 25}
			try {student?: no}
			try {if all [age > 18  age < 30][print "Young"]}
			try {if any [student?  age < 26][print "$5"]}
			{`any` also returns the first value that is not false. This is how you write a default value:}
			try {name: none}
			try {print ["Hello" any [name "stranger"]]}

		step "Many cases"
			{`case` takes the first condition that is true. `switch` looks for a value in a list.}
			code {Red [Title: "Weather"]

degrees: 23
weather: 'sun

print case [
	degrees < 0  ["Stay in bed."]
	degrees < 15 ["Take a coat."]
	degrees < 28 ["Go out!"]
	true         ["Go swimming."]
]

print switch/default weather [
	sun       ["Take a hat."]
	rain snow ["Take an umbrella."]
]["Look at the sky first."]
}
			task {Try other values. Then add the case of the wind: `Take a kite.`}
	]

	lesson "Repeat" "Loops for every need" [
		step "A number of times"
			try {loop 3 [prin "Ho! "]}
			{`repeat` also counts, in a word of your choice:}
			try {repeat n 5 [print [n "x 7 =" n * 7]]}
			{These are functions, not a special syntax. Their last argument is a block of code.}

		step "For each value"
			{`foreach` takes the values of a list one after the other:}
			try {foreach city ["Oslo" "Lima"][print city]}
			{It can take several values at a time:}
			try {foreach [name age] ["Nina" 32 "Bob" 45][
	print [name "is" age]
]}
			{A text is a series of characters, so the same loop works there:}
			try {foreach letter "Red" [print letter]}

		step "As long as needed"
			{`while` repeats a block as long as a condition is true. How many times can you double a coin before you
				have a million?}
			try {coins: 1 days: 0
while [coins < 1'000'000][
	coins: coins * 2
	days: days + 1
]
print [days "days"]}
			{`until` has only one block, and stops when its last value is true:}
			code {Red [Title: "Rocket"]

count: 5

until [
	print count
	wait 0.5
	count: count - 1
	count = 0
]

print "Lift off!"
}

		step "Leave a loop"
			{`break` leaves the loop, and `continue` goes directly to the next turn.}
			try {foreach n [3 8 12 5][
	if n > 10 [break]
	print n
]}
			try {repeat n 6 [
	if odd? n [continue]
	print n
]}

		step "Loops in a loop"
			{The block of a loop can contain other loops. Can you guess what this one draws?}
			code {Red [Title: "Surprise"]

height: 8

repeat line height [
	loop height - line [prin " "]
	loop 2 * line - 1 [prin "*"]
	print ""
]
}
			task {Give it a trunk: after the big loop, print seven spaces and a `#`, twice. Then make it taller. How
				many spaces does the trunk need now?}

		step "Loops make pictures"
			{A picture with 36 circles needs a loop too. Each turn rotates the paper by 10 degrees, then draws a
				circle:}
			code {Red [Title: "Flower" Needs: View]

flower: collect [
	keep [line-width 2 pen crimson]
	keep [fill-pen 255.120.160.225]
	loop 36 [
		keep [rotate 10 160x160 circle 160x95 60]
	]
]

view/tight [
	title "Flower"
	base 320x320 white draw flower
]
}
			task {Change the numbers: 20 degrees, bigger circles, other colors.}
	]

	lesson "Rock, paper, scissors" "Your first game, in the console" [
		step "Ask a question"
			{`ask` waits for an answer. Run this script, then type your answer in the console, and Enter.}
			code {Red [Title: "Rock, paper, scissors"]

name: ask "What is your name? "
print ["Hello" name "- let's play!"]
}

		step "Two players"
			{You choose, then the computer does. `ask` gives a text, and `to word!` makes a word from it.}
			code {Red [Title: "Rock, paper, scissors"]

random/seed now/time/precise

you: to word! ask "rock, paper or scissors? "
me: random/only [rock paper scissors]

print ["I play" me]
}

		step "Who wins?"
			{You could write a condition for each case. But the rules of the game are data, so write them as data:
				each word is followed by the one that it beats.}
			code {Red [Title: "Rock, paper, scissors"]

random/seed now/time/precise

beats: [rock scissors  scissors paper  paper rock]

you: to word! ask "rock, paper or scissors? "
me: random/only [rock paper scissors]

print ["I play" me]
print case [
	you = me              ["Same choice!"]
	me = select beats you ["You win!"]
	true                  ["I win!"]
]
}
			{`select` finds a word in the block, and returns the next value.}

		step "Keep the score"
			{A loop around the game, two counters, and the first one to reach three points wins.}
			code {Red [Title: "Rock, paper, scissors"]

random/seed now/time/precise

beats: [rock scissors  scissors paper  paper rock]
yours: mine: 0

until [
	you: to word! ask "rock, paper or scissors? "
	me: random/only [rock paper scissors]
	print ["I play" me]
	case [
		you = me              [print "Same choice!"]
		me = select beats you [yours: yours + 1]
		true                  [mine: mine + 1]
	]
	print ["You:" yours " Me:" mine]
	any [yours = 3  mine = 3]
]

print either yours = 3 ["You are the best!"]["I win!"]
}

		step "Change the rules"
			{What happens if you answer `banana`? The computer wins, since `banana` beats nothing. That is a bit
				hard. This function asks again until the answer is in the rules:}
			code {Red [Title: "Rock, paper, scissors"]

random/seed now/time/precise

beats: [rock scissors  scissors paper  paper rock]

ask-player: func [question][
	until [
		answer: attempt [to word! ask question]
		find beats answer
	]
	answer
]

you: ask-player "rock, paper or scissors? "
me: random/only extract beats 2

print ["I play" me]
print case [
	you = me              ["Same choice!"]
	me = select beats you ["You win!"]
	true                  ["I win!"]
]
}
			{`attempt` gives `none` in place of an error: an empty answer, for example, cannot become a word.}
			{Now the words of the game are only in one place. You can invent another game without a new line of code.}
			task {Play with other words: `[fire wood  wood water  water fire]`. Do not forget the question.}
	]
]
