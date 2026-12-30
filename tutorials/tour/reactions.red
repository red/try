Red [
	Title: "The tour, chapter: Reactions"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter reactions "Reactions" "Values that stay up to date"

	lesson "Reactions" "Values that stay up to date" [
		step "No event to handle"
			{`react` gives a rule to a widget. Red evaluates the rule again each time a value that it uses changes.}
			code {Red [Title: "Reactions" Needs: View]

view [
	title "Reactions"
	below
	size: slider 280 30%
	text 280x90 "Red" font-color red react [
		face/font/size: 8 + to integer! 40 * size/data
	]
]
}
			{The slider has no action: it does not know that a text depends on it.}
			try {size/data: 90%}

		step "Several sources"
			{A rule can use any number of values. This one uses the three fields, and nothing has to list them.}
			code {Red [Title: "Tip calculator" Needs: View]

view [
	title "Tip"
	style label: text 80 right
	label "Bill:"	bill: field 100 "48.50"  return
	label "Tip:"	tip: slider 100 15%		 return
	label "People:"	people: field 100 "3"	 return
	label "Each:"	text 180 bold font-size 14 react [
		if all [number? bill/data integer? people/data][
			total: bill/data * (1 + to float! tip/data)
			each: total / people/data
			face/text: form round/to each 0.01
		]
	]
]
}
			task {Show the tip as a percentage after the slider: `text 50 react [face/text: form round tip/data]`.}

		step "Chains"
			{A value changed by a rule can start another rule.}
			code {Red [Title: "Chains" Needs: View]

view [
	title "Chains"
	below
	first-one: slider 280 80%
	second-one: slider 280 react [
		face/data: 100% - first-one/data
	]
	base 280x100 react [
		face/color: as-color
			to integer! 255 * first-one/data
			to integer! 255 * second-one/data
			120
	]
]
}
			{Move the first slider: the second one follows, then the color.}

		step "Reactive objects"
			{Reactions are not only for windows. In a *reactor*, `relate` defines a field that stays up to date.}
			try {box: make reactor! [
	width:	120
	height:	60
	relate area: [width * height]
]}
			try {box/area}
			try {box/width: 200}
			try {box/area}
			{It works as in a spreadsheet, with objects instead of cells.}

		step "Data on one side, window on the other"
			{The data does not know the window, and the window has no code to update itself.}
			code {Red [Title: "Data and window" Needs: View]

box: make reactor! [
	width:	120
	height:	60
	relate area: [width * height]
]

view [
	title "Data and window"
	size 340x240
	at 20x20 base leaf react [
		face/size: as-pair box/width box/height
	]
	at 20x200 text 200 react [
		face/text: rejoin ["Area: " box/area]
	]
]
}
			{Change the data, only the data:}
			try {box/width: 300}
			try {repeat i 150 [box/height: i  wait 0.01]}
	]

	lesson "Data that is alive" "Rules without any window" [
		step "Outside of a window"
			{`react` also works alone. The rule is evaluated once at the start, then each time a value that it uses
				changes:}
			try {weather: make reactor! [degrees: 20]}
			try {react [print ["It is" weather/degrees]]}
			try {weather/degrees: 25}
			try {weather/degrees: -5}
			{Nobody called `print`. Changing the value was enough.}

		step "Rules in a chain"
			{A field can depend on another one, which depends on another one. When the first one changes, Red
				follows the chain:}
			code {Red [Title: "Shop"]

basket: make reactor! [
	price:	$12
	count:	2
	relate goods:	 [price * count]
	relate delivery: [either goods > $50 [$0][$6]]
	relate total:	 [goods + delivery]
]

print basket
}
			try {basket/count: 5}
			try {basket/total}
			try {basket/delivery}
			task {Add a field `discount`: $5 when there are more than 10 articles.}

		step "What is inside counts too"
			{A `reactor!` sees a new value in one of its fields. A `deep-reactor!` also sees the changes inside a
				block or a text. So a list on the screen can follow a block:}
			code {Red [Title: "Guests" Needs: View]

party: make deep-reactor! [guests: ["Nina" "Bob"]]

view/flags [
	title "Guests"
	below
	field 200 hint "A name, then Enter" on-enter [
		append party/guests copy face/text
		clear face/text
	]
	text 200 react [
		face/text: form length? party/guests
	]
	text-list 200x160 react [
		face/data: copy party/guests
	] react [face/size: face/parent/size - 20x86]
] 'resize
}
			{Type names in the window, or change the block from the console:}
			try {append party/guests "Zoe"}
			try {sort party/guests}
			try {remove party/guests}

		step "Stop a rule"
			{`react` returns the rule, and `react/unlink` stops it. The second argument is the object, or `'all`.}
			try {weather: make reactor! [degrees: 20]}
			try {rule: react [print weather/degrees]}
			try {weather/degrees: 21}
			try {react/unlink rule 'all}
			try {weather/degrees: 22}
			{And `clear-reactions` stops all the rules at once.}
	]

	lesson "Things that follow" "Ropes, triangles and mirrors" [
		step "A rope"
			{Three widgets: two balls that you can move, and a drawing behind them. The drawing has a rule, and the
				balls know nothing about it.}
			code {Red [Title: "Rope" Needs: View]

view/tight [
	title "A rope"
	size 400x260
	at 0x0 base 400x260 white draw [
		pen 200.170.120
		line-width 6
		line 0x0 0x0
	] react [
		change at face/draw 6 reduce [
			one/offset + 20
			two/offset + 20
		]
	]
	style ball: base 40x40 glass loose draw [
		pen off fill-pen crimson circle 20x20 20
	]
	at 60x50   one: ball
	at 280x160 two: ball
]
}
			task {Show the length of the rope in the title: `face/parent/text: form distance? one two`.}

		step "A triangle"
			{Now three points. The shape and the text follow them:}
			code {Red [Title: "Triangle" Needs: View]

view/tight [
	title "Triangle"
	size 400x300
	at 0x0 base 400x300 white draw [
		pen crimson
		line-width 3
		fill-pen 255.225.225
		triangle 0x0 0x0 0x0
	] react [
		change at face/draw 8 reduce [
			a/offset + 10  b/offset + 10  c/offset + 10
		]
	]
	style point: base 20x20 glass loose draw [
		pen off fill-pen crimson circle 10x10 10
	]
	at 180x40  a: point
	at 60x220  b: point
	at 320x200 c: point
	at 10x10 text 300 white react [
		around: (distance? a b) + (distance? b c)
			+ distance? c a
		face/text: rejoin ["Around: " round around]
	]
]
}
			task {Add a small circle in the middle of the three points: `a/offset + b/offset + c/offset / 3`.}

		step "One rule for many"
			{With `react/link`, the rule is a function, and you say which objects it links. Here, each ball on the
				right is the mirror of a ball on the left:}
			code {Red [Title: "Mirror" Needs: View]

mirror: func [left [object!] right [object!]][
	right/offset: as-point2D
		370 - left/offset/x
		left/offset/y
]

view/tight [
	title "Mirror"
	size 400x260
	style ball: base 30x30 glass draw [
		pen off fill-pen gray circle 15x15 15
	]
	style taken: ball loose on-create [
		face/draw/fill-pen: purple
	]
	at 0x0 base 200x260 white
	at 200x0 base 200x260 linen
	at 60x40   a: taken  at 0x0 a2: ball
	at 110x110 b: taken  at 0x0 b2: ball
	at 40x190  c: taken  at 0x0 c2: ball
	do [
		react/link :mirror [a a2]
		react/link :mirror [b b2]
		react/link :mirror [c c2]
	]
]
}
			{Move the purple balls. The same function works for all the pairs.}
			{The example *Worm* links 25 balls in this way, each one with the next one.}
	]

	lesson "A form that checks itself" "Messages and buttons that adapt" [
		step "Is it correct?"
			{The rule reads the field, and writes the message. It runs at each letter that you type.}
			code {Red [Title: "Age" Needs: View]

view [
	title "Your age"
	below
	age: field 220 hint "Your age"
	text 220 font-color red react [
		good?: all [
			integer? age/data
			age/data > 0
			age/data < 130
		]
		face/text: either good? ["Thank you"][
			"A number, please"
		]
		face/font/color: either good? [leaf][red]
	]
]
}
			task {Say "Really?" when the age is over 110.}

		step "How good is it?"
			{A password is better with several kinds of characters. Each good point fills one quarter of the bar:}
			code {Red [Title: "Password" Needs: View]

lower:  charset [#"a" - #"z"]
upper:  charset [#"A" - #"Z"]
digits: charset [#"0" - #"9"]

judge: function [password [string!] return: [integer!]][
	score: 0
	if 8 <= length? password [score: score + 1]
	foreach group reduce [lower upper digits][
		if find/case password group [score: score + 1]
	]
	score
]

view [
	title "Password"
	below
	secret: field 260 password hint "New password"
	base 260x8 silver draw [
		pen off fill-pen red box 0x0 0x8
	] react [
		score: judge any [secret/text ""]
		color: pick [red orange gold leaf] max 1 score
		face/draw/fill-pen: get color
		face/draw/7: as-pair score * 65 8
	]
]
}

		step "The button waits"
			{The button can be used only when everything is right. No event needs to think of it:}
			code {Red [Title: "Sign up" Needs: View]

view [
	title "Sign up"
	below
	name:  field 240 hint "Name"
	email: field 240 hint "Email"
	rules: check 240 "I agree with the rules"
	button 240 "Create my account" [
		print ["Welcome" name/text]
		unview
	] react [
		face/enabled?: to logic! all [
			not empty? name/text
			find email/text #"@"
			rules/data
		]
	]
]
}
			{When you add a field to a form, you add a line to the rule, and that is all.}
			task {Refuse a name with fewer than three letters. Add this test after the first one: a new field has no
				text at all, so nothing to count.}
	]
]
