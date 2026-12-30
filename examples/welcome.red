Red [Title: "Welcome" Needs: View]

; This code makes the window that you see.
; Change it, then press Run.

view [
	title "Welcome"
	backdrop white

	text 260 "What is your name?"
	return
	name: field 260 "Neo"
	return
	size: slider 260 50%
	return
	text 260x60 bold center font-color red react [
		face/text: rejoin ["Hello " name/text "!"]
		face/font/size: 10 + to integer! size/data * 20
	]
	return
	button 260 "Say it in the console" [
		print ["Hello" name/text]
	]
]
