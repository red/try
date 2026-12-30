Red [
	Title:	 "Tile game"
	Purpose: "An implementation in Red of the 4x4 sliding tile puzzle"
	Author:  "Rudolf W. Meijer (meijeru)"
	Needs:	 View
	Usage:	 {
		Click on any tile that is adjacent to the empty space, and it will shift to that space. This version starts in
		order: ask someone else to mess it up for you first, or type MIX in the console.
	}
]

mix: func ["Clicks on 999 random tiles"][
	loop 999 [do-actor random/only empty/parent/pane none 'click]
	exit
]

view/tight [
	title "Tile game"
	style piece: button 60x60 font-size 12 bold [
		delta: absolute face/offset - empty/offset
		if delta/x + delta/y > 90 [exit]
		pos: face/offset face/offset: empty/offset empty/offset: pos
	]
	piece "1"  piece  "2" piece  "3" piece  "4" return
	piece "5"  piece  "6" piece  "7" piece  "8" return
	piece "9"  piece "10" piece "11" piece "12" return
	piece "13" piece "14" piece "15" empty: piece ""
]
