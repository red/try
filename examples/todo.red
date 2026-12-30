Red [Title: "To do" Needs: View]

; The tasks are a block. SAVE/ALL writes it in a file as it is,
; and LOAD/ALL brings it back: close the window, run again, the
; tasks are still there.

file: %todo.txt
tasks: any [
	attempt [load/all file]
	copy [
		["Learn Red" #(true)]
		["Invent a dialect" #(false)]
		["Take a break" #(false)]
	]
]

show-tasks: function [][
	list/pane: layout/only/tight collect [
		foreach task tasks [
			keep compose [
				check 270x28 white left font-size 12 (task/1)
				(task/2) extra (reduce [task]) [
					face/extra/2: face/data
					save/all file tasks
				]
				button 28x28 "x" extra (reduce [task]) [
					remove find/same/only tasks face/extra
					show-tasks
				]
				return
			]
		]
	]
	save/all file tasks
]

add-task: func [][
	unless empty? new/text [
		repend/only tasks [copy new/text no]
		new/text: copy ""
		show-tasks
	]
]

view/flags [
	title "To do"
	backdrop white
	new: field 230x30 font-size 12 hint "What else?"
		on-enter [add-task]
	button 60x30 "Add" [add-task]
	return
	list: panel 300x240 white
		react [face/size: face/parent/size - 20x60]
	do [show-tasks]
] 'resize
