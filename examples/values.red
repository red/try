Red [Title: "Values of many types"]

; You write dates, colors, prices, files and web addresses
; as they are, and Red knows what they mean.

samples: [
	42  3.14  25%  $19.95  "text"  #"R"
	2027-01-01  10:30  255.128.0  640x480
	%photo.png  https://www.red-lang.org  bob@example.com
]

foreach value samples [
	print [pad mold type? value 12 value]
]

; They also know how to compute:

print ["^/In 100 days:   " now/date + 100]
print ["A price and tax:" $19.95 * 1.2]
print ["Half of a size: " 640x480 / 2]
print ["A darker orange:" 255.128.0 / 2]
print ["2 hours later:  " 10:30 + 2:00]
