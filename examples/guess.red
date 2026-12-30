Red [Title: "Guess the number"]

random/seed now/time/precise
secret: random 100
tries: 0

print "I think of a number between 1 and 100."

until [
	tries: tries + 1
	guess: any [
		attempt [to integer! ask "Your guess: "]
		0
	]
	print case [
		guess < secret ["Higher!"]
		guess > secret ["Lower!"]
		true		   [["Yes! Found in" tries "tries."]]
	]
	guess = secret
]
