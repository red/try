Red [
	Title:	"Eve-style clock"
	Author: "Nenad Rakocevic"
	Needs:	View
	Notes:	"A port of the clock made by Chris Granger for Eve."
]

; Change the code in the window: the clock follows at once.

clock-demo: {
base 200x200 transparent rate 1 now draw [
    scale 2 2
    fill-pen #0B79CE pen off
    circle 50x50 45
    line-width 2
    hour: rotate 0 50x50 [pen #023963 line 50x50 50x20]
    mn:   rotate 0 50x50 [pen #023963 line 50x50 50x10]
    sec:  rotate 0 50x50 [pen #CE0B46 line 50x50 50x10]
] on-time [
    time: now/time
    hour/2: 30 * time/hour
    mn/2:   6  * time/minute
    sec/2:  6  * time/second
]
}

system/view/silent?: yes

view/flags [
	title "Eve clock demo"
	backdrop #2C3339
	across

	source: area #13181E 410x300 no-border clock-demo font [
		name: font-fixed
		size: 9
		color: hex-to-rgb #9EBACB
	]

	clock: panel 200x300 #2C3339 react [
		attempt/safer [face/pane: layout/tight/only load source/text]
	]

	; When the window gets another size, the text follows it.

	react [
		source/size: source/parent/size - 230x20
		clock/offset/x: clock/parent/size/x - 210
	]
] 'resize
