Red [Title: "The golden key"]

; A text adventure, played in the console. The world is data,
; and a few PARSE rules understand what the player types.

world: [
	kitchen "You are in the kitchen. It smells of coffee."
		[north garden  down cellar] [lamp]
	garden "You are in the garden. A bird is singing."
		[south kitchen] [key flower]
	cellar "You are in the cellar. There is an old chest."
		[up kitchen] []
]

place: 'kitchen
bag: []
won?: no

describe: function [][
	set [text exits things] next find world place
	print ["^/" text]
	print ["You can go:" extract exits 2]
	unless empty? things [print ["You see:" things]]
]

go: function [way [word!]][
	exits: pick find world place 3
	either new: select exits way [
		set 'place new
		describe
	][
		print "You cannot go there."
	]
]

take-thing: function [thing [word!]][
	things: pick find world place 4
	either found: find things thing [
		append bag take found
		print ["You have the" thing]
	][
		print ["There is no" thing "here."]
	]
]

open-chest: func [][
	case [
		place <> 'cellar	 [print "There is nothing to open."]
		not find bag 'lamp	 [print "It is too dark here."]
		not find bag 'key	 [print "The chest is locked."]
		true [
			print "It is full of gold. You win!"
			won?: yes
		]
	]
]

order: [
	any ['please | 'i | 'want 'to]
	[
		opt ['go | 'walk]
			set way ['north | 'south | 'up | 'down] (go way)
		| ['take | 'get] opt 'the
			set thing word! (take-thing thing)
		| 'open opt 'the 'chest (open-chest)
		| 'bag (print ["You have:" bag])
		| 'look (describe)
		| 'quit (won?: yes)
	]
]

print "Find the gold! Say: go north, take the lamp,"
print "open the chest, look, bag, quit."
describe

until [
	line: attempt [load/all lowercase ask "^/What now? "]
	unless parse any [line []] order [
		print "I do not understand."
	]
	won?
]
print "Thank you for playing."
