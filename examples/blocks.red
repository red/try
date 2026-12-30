Red [Title: "Code is data"]

; A block is only data, until something evaluates it.

code: [2 + 3 * 10]

print ["The code:  " mold code]
print ["Its result:" do code]

; So a program can change code, like any other list:

code/1: 100
append code [- 1]

print ["^/The code:  " mold code]
print ["Its result:" do code]

; And code can write code. Here, a function for each unit:

foreach [unit meters] [km 1000 mile 1609.344 inch 0.0254][
	set unit func [n] compose [n * (meters)]
]

print ["^/5 miles are" mile 5 "meters."]
print ["The code of MILE:" mold body-of :mile]
