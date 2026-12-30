Red [
	Title:	"Palette"
	Author: "@9214"
	Needs:	View
	Notes:	{
		Shows all the colors that have a name in Red. The first loop finds them among all the words, then the code of
		the window is made by another one.
	}
]

colors: collect [
	foreach word words-of system/words [
		if tuple? get/any word [keep word]
	]
]
colors: exclude sort colors [transparent glass]

view/tight collect [
	keep [title "Palette"]
	until [
		foreach color take/part colors 5 [
			keep reduce [
				'base 88x36
					lowercase form color
					get color
					pick [white black] gray > get color
			]
		]
		keep 'return
		empty? colors
	]
]
