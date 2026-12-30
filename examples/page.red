Red [Title: "Try Red" Needs: View]

; The program around this window is written in Red. Here is its
; code: the lists, the editor and the console are faces too.

files: try-red-bridge/sources	; [name code name code ...]
names: collect [
	foreach [name code] files [keep form name]
]

view/flags [
	title "The code of Try Red"
	list: text-list 95x700 data names select 1
	code: area 880x700 font-name font-fixed font-size 9 react [
		face/text: to string! pick files 2 * list/selected
	]
	react [	; both faces follow the size of the window
		list/size: as-pair 95 list/parent/size/y - 20
		code/size: code/parent/size - 125x20
	]
] 'resize
