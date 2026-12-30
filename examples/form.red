Red [Title: "Order a pizza" Needs: View]

; VID describes the window. Each widget can have a name, and
; an action for the main thing that the user does with it.

order: function [][
	size: either small/data ["small"]["large"]
	extras: collect [
		foreach face reduce [cheese olives basil][
			if face/data [keep face/text]
		]
	]
	print ["A" size "pizza for" name/text "with:" extras]
	print ["Spicy:" round spicy/data]
]

view [
	title "Pizza"
	backdrop 255.248.235
	style label: text 60 right font-color 120.80.40

	label "Name"  name: field 210 "Nina"
	return
	label "Size"  small: radio 70 "Small"  radio 70 "Large" yes
	return
	label "With"
	cheese: check 70 "Cheese" yes
	olives: check 65 "Olives"
	basil: check 65 "Basil" yes
	return
	label "Spicy" spicy: slider 210 30%
	return
	pad 70x5 button 210x30 "Order" bold [order]
]
