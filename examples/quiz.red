Red [Title: "Quiz" Needs: View]

; The questions are written in a dialect of our own: a plus
; sign for the good answer, a minus sign for the others.

quiz: [
	"What does Red answer to 2 + 3 * 4 ?"
		- "14"
		+ "20"
		- "24"
	"What does VIEW open?"
		+ "A window"
		- "A file"
		- "Your eyes"
	"What is a block?"
		- "An error"
		+ "Code and data"
		- "A piece of wood"
]

score: 0

ask-question: func [][
	score-text/text: rejoin ["Score: " score]
	next-button/enabled?: no
	either tail? quiz [
		verdicts: ["Perfect!" "Not bad. Run it again!"]
		question/text: pick verdicts score = 3
		foreach face reduce [a b c][face/visible?: no]
	][
		question/text: quiz/1
		foreach [face sign answer] reduce [
			a quiz/2 quiz/3
			b quiz/4 quiz/5
			c quiz/6 quiz/7
		][
			face/text: answer
			face/extra: sign
			face/color: 236.238.244
		]
	]
]

check-answer: func [face [object!]][
	if next-button/enabled? [exit]	; already answered
	if face/extra = '+ [score: score + 1]
	face/color: pick [120.210.130 250.150.150] face/extra = '+
	next-button/enabled?: yes
]

view [
	title "Quiz"
	backdrop white
	style answer: base 320x36 font-size 11 [check-answer face]
	below
	question: text 320x30 bold font-size 13
	a: answer
	b: answer
	c: answer
	across
	score-text: text 200x28 font-size 11
	next-button: button 110x28 "Next" [
		quiz: skip quiz 7
		ask-question
	]
	do [ask-question]
]
