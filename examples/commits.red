Red [
	Title:	"Last commits on red/red"
	Author: "Dave Andersen, Nenad Rakocevic"
	Needs:	View
	Notes:	"Size adapted to Try Red, resizing added."
]

; LOAD reads the address, and knows how to decode JSON. The
; block given to VIEW is written by COLLECT, from this data.
; A double-click on a line opens the page of the commit.

view/flags [
	title "Last commits"
	text-list 560x490 data collect [
		foreach event load https://api.github.com/repos/red/red/commits [
			keep first split event/commit/message newline
			keep to-issue event/html_url
		]
	] on-dbl-click [browse to-url face/data/(event/picked * 2)]
		react [face/size: face/parent/size - 20]
] 'resize
