Red [
	Title: "The tour, chapter: Everyday values"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter values "Everyday values" "Money, time, dates, links"

	lesson "Money" "money!: exact cents, change and currencies" [
		step "Exact to the cent"
			{Numbers with a decimal point are stored in base 2, where 4.35 has no exact form. Most of the time, you
				do not see it. But with prices, you can lose a cent:}
			try {4.35 * 100}
			try {to integer! 4.35 * 100}
			{Put a `$` in front of the number, and it is a `money!`. This type is stored in base 10, as you write it:}
			try {$4.35 * 100}
			try {to integer! $4.35 * 100}
			{The cent is back. In your programs, a price deserves this type.}

		step "Write and convert"
			{The minus sign comes first. In a big price, quotes help your eyes, and `print` adds them too:}
			try {debt: -$250'000}
			try {print debt * 4}
			{Numbers and texts can become prices, and prices can become numbers:}
			try {to money! 12.5}
			try {to money! "$12.50"}
			try {to float! $12.50}
			{The console shows two digits after the point, but a price keeps five of them. `mold/all` shows them all:}
			try {$20 / 7}
			try {mold/all $20 / 7}

		step "Share a bill"
			{Three friends share a bill of $100, and a cent gets lost on the way:}
			try {$100 / 3 * 3}
			{In a shop, each cent has to go somewhere. Here, the first people pay the cents that are left:}
			code {Red [Title: "Share a bill"]

share-bill: function [
	"Returns what each person pays"
	bill   [money!]
	people [integer!]
][
	part: round/down/to bill / people $0.01
	cents: to integer! bill - (part * people) / $0.01
	collect [
		repeat person people [
			keep either person <= cents [
				part + $0.01
			][
				part
			]
		]
	]
]

parts: share-bill $100 3

print parts
print ["Together:" sum parts]
}
			{`round/down/to` cuts the price at the cent. And a price divided by a price is a number: here, how many
				cents are left.}
			task {Four friends have a bill of $64, and want to add a tip of 15%. What does each one pay?}

		step "Give change"
			{The coins of a till are prices too. Take the biggest one as often as possible, then go on with the rest:}
			code {Red [Title: "Change"]

coins: [$5 $2 $1 $0.50 $0.20 $0.10 $0.05]

price: $10.60
rest: $20 - price

print ["Give back" rest]

foreach coin coins [
	count: to integer! rest / coin
	rest: rest % coin
	if count > 0 [print [count "x" coin]]
]

print "Thank you!"
}
			{`%` gives what is left after a division, and it is still a price:}
			try {$9.40 / $2}
			try {$9.40 % $2}
			task {There are no more coins of $0.20 in the till. Change the block, and run it again.}

		step "Other currencies"
			{The code of a currency can come before the `$`. Red knows 170 of them, and does not add two different
				ones:}
			try {ticket: EUR$12.50}
			try {ticket/code}
			try {ticket + USD$5}
			{To convert it, divide it by one euro. You get a number, without any currency. Then multiply it by what
				one euro costs in dollars:}
			try {ticket / EUR$1}
			try {ticket / EUR$1 * USD$1.07}
			{With these costs in a map, a program can add all the souvenirs of a journey:}
			code {Red [Title: "Souvenirs"]

; what one unit costs, in dollars
rates: #[
	EUR: USD$1.07
	GBP: USD$1.28
	JPY: USD$0.0062
]

souvenirs: [
	"Cheese" EUR$12.50
	"Teapot" GBP$24
	"Fan"    JPY$1'800
]

total: USD$0

foreach [name price] souvenirs [
	cost: rates/(price/code) * to float! price
	print [name price "=" cost]
	total: total + cost
]

print ["Together:" total]
}
			{These rates change every day. The lesson "Web addresses" shows how to ask for the ones of today.}
			task {Add a bag for 90 reals from Brazil (`BRL`). One real costs $0.18.}

		step "Savings"
			{You save $600 each year. What do you have after 20 years? The blue part is what you paid, the gold one
				comes from the bank:}
			code {Red [Title: "Savings" Needs: View]

yearly: $600

draw-savings: function [
	"Draws what you have after each year"
	rate [percent!]
][
	paid: saved: $0
	chart/draw: collect [
		keep [pen off]
		repeat year 20 [
			paid: paid + yearly
			saved: saved + yearly * (100% + rate)
			x: year * 14 - 3
			foreach [color amount] reduce [
				gold saved  water paid
			][
				height: amount / yearly * 3
				keep reduce [
					'fill-pen color 'box
					as-pair x 210 - height
					as-pair x + 11 210
				]
			]
		]
	]
	answer/text: rejoin [
		"With " rate ", you have " saved
	]
]

view [
	title "Savings"
	below
	chart: base 300x220 ivory
	slider 300 40% [
		draw-savings (round face/data) / 10
	]
	answer: text 300 center font-size 12
	do [draw-savings 4%]
]
}
			{Move the slider to change the rate. The height of a bar is `amount / yearly * 3`: the price divided by
				another price is a number, and here it becomes a number of pixels.}
			{Windows and pictures have their own chapters, right after this one.}
			task {Save $100 per month instead: change the first line. Do the bars change? Why?}
	]

	lesson "Time" "time!: durations, paces and timetables" [
		step "More than a clock"
			{You know that times can be added. The result can be longer than a day, or shorter than nothing:}
			try {20:00 + 10:00}
			try {6:45 - 7:30}
			{A `time!` is a duration, and not only what a clock shows. To go back to the clock, keep what is left
				after a division by 24 hours:}
			try {20:00 + 10:00 % 24:00}
			{Nina gets up at 6:45, and wants to sleep for seven hours and a half. When does she have to go to bed?}
			try {24:00 + 6:45 - 7:30 % 24:00}

		step "Parts and seconds"
			{You can read the parts of a time, and change them:}
			try {film: 2:05}
			try {film/hour}
			try {film/minute: 35}
			try {film}
			{After the seconds, a point gives you their fractions. Mind the zeros at the start: `3:42` is a long
				film, and `0:03:42` is a song.}
			try {0:03:42 * 2}
			try {0:00:00.25 * 3}
			{A time can become a number of seconds, and a number of seconds can become a time:}
			try {to integer! 1:30}
			try {to time! 10'000}

		step "How fast?"
			{Divide a time by a number, and you get a time. Divide it by another time, and you get a number:}
			try {1:30 / 2}
			try {1:30 / 0:20}
			{Bob runs a marathon, 42.195 kilometers, in 3 hours and 45 minutes. How long does he need for one
				kilometer? And how many kilometers does he run in one hour?}
			try {round 3:45 / 42.195}
			try {42.195 / (3:45 / 1:00)}
			{The same division says how much of this day is over:}
			try {round to percent! now/time / 24:00}
			task {Nina runs 10 kilometers in 52 minutes. Is she faster than Bob?}

		step "A concert"
			{A list of songs and their lengths. `sum` adds the times, `average` too, and one more addition gives the
				hour of each song:}
			code {Red [Title: "Concert"]

songs: [
	"Morning train"  0:03:42
	"Blue kettle"    0:02:58
	"Two left shoes" 0:04:21
	"Rain on Monday" 0:05:07
]

lengths: extract next songs 2

print ["Together:" sum lengths]
print ["Average: " round average lengths]
print ["Longest: " last sort lengths]

hour: 20:30

foreach [name length] songs [
	print [hour name]
	hour: hour + length
]

print [hour "The end"]
}
			task {Leave 20 seconds for the applause after each song.}

		step "The next bus"
			{`round/ceiling/to` goes up to the next multiple of a time. With a bus every 12 minutes, that is all you
				need:}
			try {round/ceiling/to 10:31 0:12}
			try {round/ceiling/to now/time 0:12}
			{And when the first bus leaves at 6:05? Then round the time that has passed since 6:05:}
			code {Red [Title: "Next buses"]

start: 6:05
every: 0:12

passed: max 0:00 now/time - start
bus: start + round/ceiling/to passed every

print ["It is" now/time]

loop 3 [
	print [bus % 24:00 "in" bus - now/time]
	bus: bus + every
]

print "Have a good trip!"
}
			task {The last bus leaves at 23:30. After that, print `No bus before 6:05`.}

		step "Fast eyes"
			{A time also says how often something happens: `rate 0:0:2` means every two seconds. This game waits for
				a time that you cannot guess, and measures yours:}
			code {Red [Title: "Fast eyes" Needs: View]

random/seed now/time/precise

hide-light: func [][
	start: none
	light/color: crimson
	light/rate: 0:0:1 + random 0:0:4
]

view [
	title "Fast eyes"
	below
	light: base 280x160
		on-time [
			face/rate: none
			face/color: leaf
			start: now/precise
		]
		on-down [
			answer/text: either start [
				form difference now/precise start
			][
				"Too early!"
			]
			hide-light
		]
	answer: text 280 center font-size 14
		"Click when it turns green"
	do [hide-light]
]
}
			{`now/precise` is a date with its hour, down to the fractions of a second. The `difference` of two dates
				is a time.}
			task {Keep the best time in a word, and show it after yours.}
	]

	lesson "Calendar" "date!: weeks, months and time zones" [
		step "The parts of a date"
			{You know the day, the month and the year. A `date!` has other parts:}
			try {day: 25-Dec-2026}
			try {day/yearday}
			try {day/isoweek}
			try {day/weekday}
			{It is the day 5 of its week, a Friday. You can change these parts too. Ask for the day 1, and the date
				moves to the Monday of the same week:}
			try {day/weekday: 1}
			try {day}
			{The 100th day of a year is as simple:}
			try {day/yearday: 100}
			try {day}
			{And Red refuses a day that does not exist:}
			try {29-Feb-2027}

		step "The end of the month"
			{31 January, one month later: what should it give? There is no 31 February, so the date goes on into March:}
			try {day: 31-Jan-2027}
			try {day/month: 2}
			try {day}
			{How do you find the last day of a month, then? Take the first day of the next one, and go back by one day:}
			code {Red [Title: "Ends of months"]

find-last-day: function [
	"Returns the last day of the same month"
	day [date!]
][
	day/day: 1
	day/month: day/month + 1
	day - 1
]

repeat month 12 [
	print find-last-day make date! reduce [1 month 2027]
]
}
			{`make date!` takes a day, a month and a year. There is no table with the lengths of the months, and no
				rule for the leap years: the calendar is in the type.}
			try {find-last-day 1-Feb-2028}
			task {Write `leap-year?`. It takes a year, and says if February has 29 days.}

		step "Find a day"
			{A week goes from Monday to Sunday. So the Sunday of the week of 1 May is also the first one of the
				month. Seven days later, it is Mother's Day in many countries:}
			try {day: 1-May-2027}
			try {day/weekday: 7}
			try {day + 7}
			{And when is the next Friday the 13th? Look at three years of months, and keep the Fridays:}
			code {Red [Title: "Friday the 13th"]

day: now/date
day/day: 13

fridays: collect [
	loop 36 [
		if all [day/weekday = 5  day >= now/date][
			keep day
		]
		day/month: day/month + 1
	]
]

foreach day fridays [
	print [day "in" day - now/date "days"]
]
}
			{After December comes the month 13, and the date understands it: it goes to January of the next year.}
			task {On which days of the week are your next ten birthdays?}

		step "The same moment elsewhere"
			{After a slash, a date can have an hour, and then a time zone. It becomes a moment, the same one for
				everybody:}
			try {meeting: 14-Mar-2027/9:30+1:00}
			{What do the clocks of Tokyo show at this moment?}
			try {meeting/timezone: 9:00}
			try {meeting}
			{Other digits, but the same moment. Red compares the moments, and not the digits:}
			try {meeting = 14-Mar-2027/9:30+1:00}
			{A plane leaves Paris on 14 March at 13:25, and lands in Tokyo on 15 March at 11:10. How long is the
				flight?}
			try {difference 15-Mar-2027/11:10+9:00
	14-Mar-2027/13:25+1:00}
			{Sites and programs often write a moment in this way, and Red reads it too. The `Z` is for the zone zero:}
			try {2027-03-14T09:30:00Z}
			{Others count the seconds since the first day of 1970:}
			try {to date! 1'800'000'000}

		step "New Year, city by city"
			{When it is midnight in Auckland, what time is it for you?}
			code {Red [Title: "New Year"]

cities: [
	"Auckland"   13:00
	"Tokyo"       9:00
	"Kathmandu"   5:45
	"Paris"       1:00
	"New York"   -5:00
	"Honolulu"  -10:00
]

foreach [city zone] cities [
	party: 1-Jan-2000/0:00
	party/year: now/year + 1
	party/zone: zone
	party/timezone: now/zone
	print [pad city 10 party/date party/time]
]
}
			{`/zone` only says where the clock is. `/timezone` goes to another place, and moves the hour with it.}
			{`now/zone` is the zone of your computer. It is the same type of value as a duration: a `time!`.}
			task {Add your own city, and one where you have a friend.}

		step "A calendar"
			{Do you need a library to show a month? Its first cell is the Monday of the week of the 1st, and each
				cell adds one day:}
			code {Red [Title: "Calendar" Needs: View]

month: now/date
month/day: 1

show-month: function [][
	name/text: rejoin [
		pick system/locale/months month/month
		" " month/year
	]
	day: month
	day/weekday: 1
	foreach cell skip cells/pane 7 [
		cell/text: form day/day
		cell/extra: day
		cell/color: case [
			day = now/date           [gold]
			day/month <> month/month [240.240.240]
			day/weekday > 5          [210.228.245]
			true                     [white]
		]
		day: day + 1
	]
]

move-month: func [count [integer!]][
	month/month: month/month + count
	show-month
]

view compose/deep [
	title "Calendar"
	button 40 "<" [move-month -1]
	name: text 178 center font-size 14
	button 40 ">" [move-month 1]
	return
	cells: panel [
		origin 0x0 space 2x2
		style cell: base 38x32 [
			print [face/extra - now/date "days"]
		]
		(collect [
			foreach name system/locale/days [
				keep compose [
					text 38 center (copy/part name 2)
				]
			]
			loop 6 [
				keep 'return
				loop 7 [keep 'cell]
			]
		])
	]
	do [show-month]
]
}
			{The panel starts with the names of the seven days, so `skip` jumps over them. Click on a day, and the
				console says how far it is.}
			task {Add a button "Today", which comes back to this month.}
	]

	lesson "Web addresses" "url!: build them, read them, follow them" [
		step "An address is a value"
			{Red recognizes an address by its form: a name, a colon, and something right after it. No quotes,
				because it is not a text. It is a `url!`:}
			try {site: https://www.red-lang.org}
			try {type? site}
			try {url? "https://www.red-lang.org"}
			try {type? mailto:nina@example.com}
			{So a function can ask for an address, and a program can find one among other values:}
			try {find ["Red" 2011 https://red-lang.org] url!}
			{It is also a series of characters, and the words that you know for texts work with it:}
			try {find site "red"}
			try {copy/part site 5}
			{`to` goes from a text to an address, and back:}
			try {to url! "https://www.red-lang.org"}
			try {to string! site}

		step "Build an address"
			{Slashes lead from an address to its pages, as they lead from a folder to its files:}
			try {site: https://www.red-lang.org}
			try {site/p/about.html}
			try {page: "download.html"}
			try {site/p/:page}
			{An address cannot contain a space. Red writes it in the way that the web wants, and accents too:}
			try {page: "tea time"}
			try {site/:page}
			{Some signs have a role in an address, such as `&`, `?` and `=`. When they belong to a text, `enhex`
				hides them, and `dehex` shows them again:}
			try {enhex "fish & chips"}
			try {dehex "fish%20%26%20chips"}

		step "Take it apart"
			{`decode-url` makes an object with all the parts of an address, and `encode-url` puts them together again:}
			try {parts: decode-url
	https://example.com/tea?color=green}
			try {parts/host}
			try {parts/host: "shop.example.com"}
			try {encode-url parts}
			{What follows the `?` is a list of names and values. This function makes a map of them:}
			code {Red [Title: "Options"]

read-options: function [
	"Returns the options of an address"
	address [url!]
][
	options: make map! 8
	text: select decode-url address 'query
	foreach [name value] split text charset "=&" [
		options/(to word! name): load dehex value
	]
	options
]

trip: https://example.com/?on=14-Mar-2027&at=9:30&max=$45

options: read-options trip

foreach [name value] options [
	print [name value "is a" type? value]
]
}
			{Look at the result: a date, an hour and a price. `load` has read each text as you would write it in Red.}
			try {options/max * 2}
			task {What happens with an address without options? Correct the function, so that it returns an empty map.}

		step "The links of a page"
			{`read` brings a page as a text. This one presents Red on GitHub, and its links look like this:
				`[text](address)`. `parse` collects what is between the parentheses:}
			code {Red [Title: "Links"]

site: https://raw.githubusercontent.com/red/red/master

page: read site/README.md

links: parse page [
	collect any [
		"](" copy link ["http" to ")"]
			keep (to url! link)
		| skip
	]
]

foreach link links [print link]

print [length? links "links"]
}
			{The chapter "Languages of your own" explains `parse`. Here, it reads the page from the start to the
				end: a link, or one character to skip.}
			task {Print only the links that go to `github.com`.}

		step "What is in your wallet?"
			{This site gives the rates of the European Central Bank. You ask with the address, and the answer comes
				in JSON. Two other types that you know come back here:}
			code {Red [Title: "Wallet"]

site: https://api.frankfurter.dev/v1/latest?base=EUR

answer: load-json read site
rates: answer/rates

wallet: [EUR$25 USD$50 GBP$20 JPY$3'000]
total: EUR$0

foreach price wallet [
	rate: any [select rates price/code 1]
	value: (to float! price) / rate * EUR$1
	print [price "=" value]
	total: total + value
]

print ["Together:" total]

days: now/date - load answer/date
print ["These rates are" days "days old."]
}
			{The euro is not in its own list of rates, so `any` gives 1 for it. And a number times `EUR$1` makes a
				price in euros.}
			{In the answer, the date is a text such as `"2026-12-24"`. This is one of the ways to write a date in
				Red, so `load` is enough.}
			task {Count in dollars instead. Three places have to change.}

		step "Your own links"
			{`browse` opens an address. With some links in a block, a small loop makes a window for them:}
			code {Red [Title: "My links" Needs: View]

links: [
	"The site of Red"   https://www.red-lang.org
	"Its source code"   https://github.com/red/red
	"Other examples"    https://github.com/red/code
]

view collect [
	keep [title "My links" below]
	foreach [name link] links [
		keep compose/deep [
			button 220 (name) [browse (link)]
		]
	]
]
}
			{The address goes into the action of its button as it is: a value, ready to use.}
			task {Put your own favorite pages in the block.}
	]

	lesson "The type says it all" "Four types in one block, without any label" [
		step "No labels"
			{Read this block. Nothing says what the values mean, and yet you know where the price is, and the day:}
			try {concert: ["Jazz night" 14-Mar-2027 19:30
	$45 https://example.com/jazz]}
			{Red knows it too. Ask for a type, and you get the value:}
			try {first find concert money!}
			try {first find concert date!}
			{JSON has no such types. All these values become texts, and each program has to understand them again:}
			try {to-json concert}

		step "In any order"
			{Since a type is enough to recognize a value, the order is free, and some values can be absent. `switch`
				chooses what to do for each type:}
			code {Red [Title: "Agenda"]

agenda: [
	"Dentist"    $60 3-Feb-2027 9:15
	"Jazz night" 14-Mar-2027 19:30 $45
	"Picnic"     6-Jun-2027
]

total: $0

foreach value agenda [
	switch type?/word value [
		string! [print ["^^/*" value]]
		date!   [
			print pick system/locale/days value/weekday
			print value
		]
		time!   [print ["at" value]]
		money!  [total: total + value]
	]
]

print ["^^/All this costs" total]
}
			{This block looks like a note on a piece of paper. And yet, each of its values is ready for a calculation.}
			task {Write a line of your own agenda, and add a link to one of them. The program should print the link
				too.}

		step "A type is a rule"
			{`parse` also reads blocks, and there, the name of a type is a rule: it accepts any value of this type.
				Three lines describe what an event is:}
			code {Red [Title: "Agenda"]

agenda: [
	"Dentist"    $60 3-Feb-2027 9:15
	"Jazz night" 14-Mar-2027 19:30 $45
	"Picnic"     6-Jun-2027
]

event: [
	(day: hour: price: none)
	set name string!
	any [
		set day date! | set hour time! | set price money!
	]
	(print [name "|" day "|" any [hour "all day"]])
]

print either parse agenda [some event][
	"This agenda is correct."
][
	"I do not understand this agenda."
]
}
			{Now each event comes with all its values together, and `none` for the ones that are absent.}
			task {Write a word such as `maybe` after `"Picnic"`, and run it. Then make a rule that accepts it.}

		step "The agenda in a window"
			{The same rules, a `sort`, and a card for each event. Since the date comes first in each group, the
				events are sorted by date:}
			code {Red [Title: "Agenda" Needs: View]

agenda: [
	"Picnic"     6-Jun-2027
	"Jazz night" 14-Mar-2027 19:30 $45
		https://en.wikipedia.org/wiki/Jazz
	"Dentist"    $60 3-Feb-2027 9:15
]

events: make block! 20

parse agenda [
	some [
		(day: hour: price: link: none)
		set name string!
		any [
			set day date! | set hour time!
			| set price money! | set link url!
		]
		(repend events [day name hour price link])
	]
]

sort/skip events 5

view collect [
	keep [title "Agenda" backdrop 230.235.242 below]
	foreach [day name hour price link] events [
		month: pick system/locale/months day/month
		keep compose/deep [
			panel 300x64 white [
				origin 10x10 space 10x0 below
				text 40x26 center font-size 16
					font-color crimson (form day/day)
				text 40x18 center (copy/part month 3)
				return
				text 110x22 bold (name)
				text 110x22 (form any [hour "All day"])
				return
				text 54x22 right (form any [price ""])
				return
				(either link [
					compose/deep [
						button 46 "Open" [browse (link)]
					]
				][[]])
			]
		]
	]
]
}
			{A block of values has become a small language for agendas: no keyword, no quotes around the dates, no
				conversion. That is what the types are for.}
			task {Add your own events. The cards follow the dates, and not the order of your lines.}
	]
]
