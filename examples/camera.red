Red [
	Title:	"Simple camera control demo"
	Author: "Nenad Rakocevic"
	Needs:	View
	Notes:	"Size adapted to Try Red."
]

; Click on "on" to fill the list of cameras, and to start the
; first one. The pictures stay on your computer.

view/flags [
	title "Camera"
	cam: camera 320x240
		react [face/size: face/parent/size - 180x20]
	panel [
		below
		button "on" [
			list/data: copy/deep cam/data
			cam/selected: 1
		]
		button "off" [cam/selected: none]
		list: text-list 130x140 on-change [
			cam/selected: event/picked
		]
	] react [face/offset/x: cam/size/x + 20]
] 'resize
