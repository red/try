Red [
	Title:	"Puppy Finder"
	Author: "@9214"
	Needs:	View
	Notes:	{
		A port of "Puny GUI Puppy Finder", by Matthew Carter:
		https://ahungry.com/blog/2020-04-24-Puny-GUI-Puppy-Finder.html
	}
]

view [
	title "Puppy Finder"
	below center
	button "Find a new dog" [
		puppy/image: load to-url select
			load https://dog.ceo/api/breeds/image/random
			'message
	]
	text "Click the button to see a new dog.^/Click the dog to close the app."
	puppy: image 300x240 [unview]
]
