Red [Title: "Traffic light" Needs: View]

; The behavior is written in a dialect of our own. Change the
; times, or add a line: the program reads what you wrote.

behavior: [
	stop  shows red    for 4 then go
	go    shows green  for 4 then slow
	slow  shows orange for 2 then stop
]

enter: func ["Starts a state" name [word!]][
	parse find/skip behavior name 7 [	; 7 values per line
		skip
		'shows set color word!
		'for   set left integer!
		'then  set following word!
	]
	foreach [word lamp] reduce [
		'red lamp-1 'orange lamp-2 'green lamp-3
	][
		lamp/2: either word = color [get word][60.60.60]
	]
	state-text/text: form name
]

view [
	title "Lights"
	backdrop 236.238.240
	below center
	base 180x260 236.238.240 draw [
		pen off fill-pen 30.30.34 box 40x5 140x255 18
		lamp-1: fill-pen 60.60.60 circle 90x55 32
		lamp-2: fill-pen 60.60.60 circle 90x130 32
		lamp-3: fill-pen 60.60.60 circle 90x205 32
	]
	rate 1 on-time [
		left: left - 1
		if left = 0 [enter following]
	]
	state-text: text 180 center font-size 13
	do [enter 'stop]
]
