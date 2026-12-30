Red [
	Title: "The tour, chapter: Files, data and the web"
	Notes: "Read by LESSONS/LOAD-LESSONS."
]
[
	chapter data "Files, data and the web" "Read, keep, fetch, convert"

	lesson "Files and folders" "Write, read, add, list" [
		step "Write and read"
			{The name of a file starts with `%`. It is a value of its own, a `file!`, so it needs no quotes. One
				word writes a file, and one word reads it:}
			try {write %shopping.txt "bread^^/milk^^/"}
			try {read %shopping.txt}
			try {read/lines %shopping.txt}
			try {write/append %shopping.txt "eggs^^/"}
			try {length? read/lines %shopping.txt}
			#either config/OS = 'Web [
				{Here, the files stay in your browser, and nobody else can see them. With Red on your computer, they are
					on your disk, and the code is the same.}
			][
				{The files are on your disk, in the folder that `what-dir` gives.}
			]

		step "Folders"
			{The name of a folder ends with `/`. When you read a folder, you get the block of its files:}
			try {make-dir %notes/}
			try {write %notes/monday.txt "Buy a cake"}
			try {write %notes/friday.txt "Party!"}
			try {read %notes/}
			{A folder and a name make a path, and the name can be in a word:}
			try {folder: %notes/}
			try {file: %friday.txt}
			try {read folder/:file}
			try {exists? %notes/sunday.txt}
			try {delete %notes/monday.txt}

		step "A diary"
			{Each time you run it, this program adds a line to the same file:}
			code {Red [Title: "Diary"]

line: ask "What happened today? "

write/append %diary.txt rejoin [
	now/date " - " line newline
]

print "^^/Dear diary..."
print read %diary.txt
}
			{Run it several times. Tomorrow, your sentences will still be there.}
			task {Add the time after the date, with `now/time`.}

		step "All the files of a folder"
			{A folder is a block, so a loop goes through it. This program counts the words of each text:}
			code {Red [Title: "Count the words"]

folder: make-dir %texts/

write folder/fox.txt {The quick brown fox
jumps over the lazy dog.}
write folder/hello.txt "Hello, hello, hello!"

foreach file read folder [
	text: read folder/:file
	words: length? split trim/lines text " "
	print [file "has" words "words"]
]
}
			task {Print the total too, or the longest text.}

		step "A notebook"
			{Now a real tool: a list of notes, a page to write, and a button to save.}
			code {Red [Title: "Notebook" Needs: View]

folder: make-dir %notebook/

if empty? read folder [
	write folder/welcome.txt "My first note."
	write folder/ideas.txt "A game with a cat?"
]

list-notes: function [][
	names: collect [
		foreach file read folder [keep form file]
	]
	notes/data: names
	row: find names name/text
	notes/selected: if row [index? row]
]

view/flags [
	title "Notebook"
	name: field 130 hint "Name of the note"
	button 60 "Save" [
		unless empty? name/text [
			write folder/(name/text) page/text
			list-notes
		]
	]
	return
	notes: text-list 130x207 on-change [
		name/text: copy pick face/data face/selected
		page/text: read folder/(name/text)
	] react [face/size/y: face/parent/size/y - 53]
	page: area 230x207 wrap
		react [face/size: face/parent/size - 160x53]
	do [list-notes]
] 'resize
}
			{Choose a note, change it, save it. Or write a new name to make a new note: `list-notes` then selects its
				row.}
			task {Add a button `Delete`. You know the word that it needs.}
	]

	lesson "Save your data" "Values that come back as they were" [
		step "Values, not texts"
			{`save` writes values as you would write them in a script, and `load` reads them. There is no format to
				choose, and nothing to convert:}
			try {save %garden.red [
	tulip $2 25-Mar-2027 255.0.0
]}
			try {read %garden.red}
			try {garden: load %garden.red}
			try {garden/2 * 10}
			try {garden/3 + 7}
			{The money is still money, and the date is still a date.}

		step "How many visits?"
			{A program remembers something in four lines: a first value, the file if there is one, the change, and
				the file again.}
			code {Red [Title: "Visits"]

visits: 0
if exists? %visits.red [visits: load %visits.red]

visits: visits + 1
save %visits.red visits

print ["This is your visit number" visits]
}
			{Run it several times. Close Try Red, come back, and run it again.}
			task {Say something special at the tenth visit.}

		step "Settings"
			{Many programs keep some settings. Put them in a map with their first values. Then `extend` replaces the
				ones that the file knows:}
			code {Red [Title: "Settings" Needs: View]

settings: #[name: "Nina" size: 16]

if exists? %settings.red [
	extend settings load %settings.red
]

update-card: function [][
	card/text: rejoin ["Hello " settings/name "!"]
	card/font/size: settings/size
	save %settings.red settings
]

view [
	title "Settings"
	below
	card: base 280x80 ivory font-size 16
	name: field 280 on-change [
		settings/name: face/text
		update-card
	]
	letters: slider 280 on-change [
		settings/size: 10 + to integer! face/data * 30
		update-card
	]
	do [
		name/text: copy settings/name
		letters/data: to percent! settings/size - 10 / 30
		update-card
	]
]
}
			{Change the name and the size, close the window, and run the script again: your settings are back.}
			task {Add the color of the card to the settings.}

		step "A drawing that stays"
			{A drawing is a block of commands. So the file of a drawing is its block, nothing more:}
			code {Red [Title: "Board" Needs: View]

lines: [pen navy line-width 4]
if exists? %board.red [lines: load %board.red]

view/flags [
	title "Board"
	below
	button "Clear" [
		clear skip board/draw 4
		save %board.red board/draw
	]
	board: base 400x260 ivory draw lines all-over
		on-down [
			repend face/draw [
				'line event/offset event/offset
			]
		]
		on-over [
			if event/down? [
				append face/draw event/offset
			]
		]
		on-up [save %board.red face/draw]
		react [face/size: face/parent/size - 20x53]
] 'resize
}
			{Draw something, close the window, and run it again. Then look at the file:}
			try {attempt [copy/part read %board.red 100]}
			task {Add some colors: `append` a `pen` and a color before the new line.}
	]

	lesson "Exchange with other programs" "JSON, tables and pictures" [
		step "JSON"
			{Many programs and web sites use JSON. `load-json` makes a map of it, and `to-json` goes the other way:}
			try {text: {{"name": "Nina", "pets": ["cat"]}}}
			try {person: load-json text}
			try {person/name}
			try {append person/pets "dog"}
			try {person/town: "Oslo"}
			try {to-json person}
			{Between the two, there are only Red values. All the words that you know work on them.}

		step "Tables"
			{Spreadsheets can save a table as CSV, a text with commas. `load-csv` gives a block with the rows:}
			code {Red [Title: "Shop"]

file: {article,price,number
"Tea, green",$4.50,3
Coffee,$6.20,2
Sugar,$1.90,5}

total: $0

foreach row next load-csv file [
	set [article price number] row
	cost: (load price) * load number
	print [article "costs" cost]
	total: total + cost
]

print ["Total:" total]
}
			{The first comma of `"Tea, green"` belongs to the name, and `load-csv` knows it. `next` skips the row of the
				titles.}
			try {to-csv [
	["town" "degrees"]
	["Oslo" -4]
	["Lisbon" 15]
]}

		step "From one to the other"
			{With `/header`, the first row gives names to the columns. With `/as-records`, each row becomes a map.
				And then, a table becomes JSON in one line:}
			code {Red [Title: "Convert"]

file: {name,town,age
Nina,Oslo,32
Bob,Lisbon,45}

table: load-csv/header/as-records file

print to-json/pretty table "  "
}
			try {second table}
			try {select second table "town"}

		step "Pictures"
			{A picture made with Draw can go to a file, in a format that all the programs know:}
			code {Red [Title: "Heart" Needs: View]

heart: draw 200x180 [
	pen off
	fill-pen linear 255.110.130 200.0.60 0x20 0x160
	shape [
		move 100x160
		curve -20x80 40x-10 100x50
		curve 160x-10 220x80 100x160
	]
]

save/as %heart.png heart 'png
print ["The file has" size? %heart.png "bytes"]

view [
	title "From the file"
	image %heart.png
]
}
			{The formats have the name of *codecs*. Here is the list:}
			try {words-of system/codecs}
			task {Save it as `jpeg`, and compare the sizes of the two files.}
	]

	lesson "Data from the web" "Read an address like a file" [
		step "Ask an encyclopedia"
			{The address of a page is a value too, a `url!`. `read` accepts it like the name of a file. Many sites
				answer in JSON when a program asks:}
			code {Red [Title: "Subjects"]

site: https://en.wikipedia.org/api/rest_v1/page/summary/

foreach subject ["Oslo" "Tea" "Kangaroo"][
	page: load-json read rejoin [site subject]
	print [page/title "-" page/description]
]
}
			try {page/extract}
			task {Put other subjects in the block.}

		step "The weather, now"
			{This site wants a place, and its answer has several levels. A path goes down to the value:}
			code {Red [Title: "Weather"]

towns: [
	"Oslo"		59.9 10.7
	"Lisbon"	38.7 -9.1
	"Tokyo"		35.7 139.7
	"Sydney"	-33.9 151.2
]

site: https://api.open-meteo.com/v1/forecast?

foreach [name latitude longitude] towns [
	answer: load-json read rejoin [
		site "latitude=" latitude
		"&longitude=" longitude
		"&current=temperature_2m"
	]
	print [name answer/current/temperature_2m "degrees"]
]
}
			try {answer}
			task {Add your own town. A map on the web gives you its two numbers.}

		step "An encyclopedia with pictures"
			{Add a window, and it becomes a program that you can use. Type a subject, then press Enter:}
			code {Red [Title: "Encyclopedia" Needs: View]

site: https://en.wikipedia.org/api/rest_v1/page/summary/

search: function [subject [string!] /extern page][
	summary/text: "Searching..."
	photo/image: none
	page: attempt [
		load-json read rejoin [site enhex subject]
	]
	unless page [
		summary/text: "I found nothing."
		exit
	]
	summary/text: page/extract
	if page/thumbnail [
		picture: load to url! page/thumbnail/source
		ratio: min
			160.0 / picture/size/x
			200.0 / picture/size/y
		photo/size: to pair! picture/size * ratio
		photo/image: picture
	]
]

view/flags [
	title "Encyclopedia"
	field 160 "Red panda" focus on-enter [
		search face/text
	]
	return
	photo: image 160x200 white
	summary: area 250x200 wrap
		react [face/size: face/parent/size - 190x53]
	do [search "Red panda"]
] 'resize
}
			{Fewer than forty lines, and no library to install.}
			task {Add a button that opens the full page: `browse to url! page/content_urls/desktop/page`.}

		step "When there is no answer"
			{The web can be slow, closed or full. `attempt` gives `none` instead of an error, and `try` gives the error
				itself:}
			try {attempt [read https://nowhere.invalid]}
			try {problem: try [
	read https://nowhere.invalid
]
problem/id}
			#if config/OS = 'Web [
				{There is one more rule here: a web page may only read the sites that allow it. It comes from the
					browsers, and not from Red. The same script reads any address when it runs on your computer.}
			]
	]

	lesson "Bits and bytes" "What is really in a file" [
		step "Everything is a number"
			{A file is a series of bytes, numbers from 0 to 255. Red has a type for them, `binary!`, written with two
				characters for each byte:}
			try {to binary! "Red"}
			try {first to binary! "Red"}
			try {to string! #{526564}}
			{Some characters need several bytes. `length?` counts what is in the series:}
			try {length? "é"}
			try {length? to binary! "é"}
			{Bytes can also be a number:}
			try {to integer! #{0100}}

		step "Inside a picture"
			{A binary is a series, so `at` and `copy` work. Let's open a picture and read what its first bytes say:}
			code {Red [Title: "Inside"]

sun: draw 320x200 [fill-pen gold circle 160x100 80]
save/as %sun.png sun 'png

bytes: read/binary %sun.png

print ["Bytes: " length? bytes]
print ["Start: " copy/part bytes 8]
print ["Format:" to string! copy/part at bytes 2 3]
print ["Width: " to integer! copy/part at bytes 17 4]
print ["Height:" to integer! copy/part at bytes 21 4]
}
			{That is how the programs know the size of a picture without reading all of it.}

		step "Smaller, and sure"
			{`compress` makes data smaller, above all when it repeats itself:}
			try {length? text: append/dup "" "tea " 500}
			try {length? small: compress text 'gzip}
			try {text = to string! decompress small 'gzip}
			{`checksum` is a kind of fingerprint. Change one letter, and it is another one:}
			try {checksum "Red" 'sha256}
			try {checksum "red" 'sha256}
			{With this, you can check that a file has arrived without a mistake.}

		step "A secret in a picture"
			{A color has three numbers. If the last bit of one of them changes, the color moves by 1, and nobody can
				see it. Eight pixels can hide a letter:}
			code {Red [Title: "Secret picture" Needs: View]

photo: draw 200x150 [
	pen off
	fill-pen linear 90.160.230 250.220.190 0x0 0x100
	box 0x0 200x150
	fill-pen 255.240.180 circle 150x40 18
	fill-pen 90.110.140 triangle -20x120 50x30 120x120
	fill-pen 70.90.120 triangle 60x120 130x55 210x120
	fill-pen 60.120.70 box 0x105 200x150
]

hide-text: function [picture [image!] text [string!]][
	picture: copy picture
	bits: enbase/base rejoin [text null] 2
	repeat i length? bits [
		color: picture/:i
		color/1: color/1 and 254
		if bits/:i = #"1" [color/1: color/1 + 1]
		picture/:i: color
	]
	picture
]

find-text: function [picture [image!]][
	bits: copy ""
	repeat i length? picture [
		append bits pick "10" odd? first picture/:i
	]
	bytes: debase/base bits 2
	to string! copy/part bytes find bytes #{00}
]

secret: hide-text photo "The key is under the flowerpot."

view [
	title "Which one has a secret?"
	image photo [answer/text: "Nothing here"]
	image secret [answer/text: find-text secret]
	return
	answer: text 400 font-size 12
]
}
			{Click on the pictures. `enbase/base` writes the text as zeros and ones, `null` says where it ends, and the
				pixels keep them.}
			task {Hide your own message. How many letters can this picture hold?}
	]
]
