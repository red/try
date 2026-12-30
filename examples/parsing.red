Red [Title: "Parse workshop" Needs: View]

; The first area is a text, the second one is Red code. Its last
; block is the rule given to PARSE. The result is below.

samples: [
	"Find phone numbers"
	{Call 555-1234 before noon,
or 555-9876 in the evening.}
	{digit: charset "0123456789"
phone: [3 digit "-" 4 digit]

[collect any [keep phone | skip]]}

	"Find the titles in HTML"
	{<h1>Red</h1><p>A language</p>
<h1>Draw</h1><p>A dialect</p>}
	{[
  collect any [
    thru "<h1>" keep to "</h1>"
  ]
]}

	"Read a configuration"
	{name: Nina
town: Oslo
age: 32}
	{[
  collect any [
    keep to ":" skip some " "
    keep to [newline | end]
    opt newline
  ]
]}

	"Check an arithmetic expression"
	{12+3*(4-1)}
	{digit: charset "0123456789"
value: [some digit | "(" sum ")"]
product: [value any [["*" | "/"] value]]
sum: [product any [["+" | "-"] product]]

[sum end]}

	"Change a text"
	{A cat is a cat.}
	{[
  any [to "cat" change "cat" "dog"]
  to end
]}
]

try-rule: function [][
	story: copy subject/text
	value: try [parse story do load/all rule/text]
	if block? value [new-line/all value no]
	result/text: either error? value [form value/id][mold value]
	if story <> subject/text [
		append result/text rejoin ["^/The text is now: " story]
	]
]

load-sample: function [number [integer!]][
	place: number - 1 * 3
	subject/text: copy samples/(place + 2)
	rule/text: copy samples/(place + 3)
	try-rule
]

view/flags [
	title "Parse workshop"
	below
	names: drop-list 430 select 1 data extract samples 3 [
		load-sample face/selected
	]
	subject: area 430x52 on-change [try-rule]
	rule: area 430x130 font-name font-fixed font-size 9
		on-change [try-rule]
	result: text 430x54 font-name font-fixed font-size 10
		font-color 170.20.40
	react [	; the texts follow the size of the window
		room: to pair! result/parent/size
		names/size/x: subject/size/x: room/x - 20
		rule/size: room - 20x179
		result/size/x: room/x - 20
		result/offset/y: room/y - 64
	]
	do [load-sample 1]
] 'resize
