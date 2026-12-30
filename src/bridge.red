Red [
	Title:   "Links between Red's runtime library and the console of the page"
	Author:  "Nenad Rakocevic"
	File:	 %bridge.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
	Notes:	 "This part of the app is compiled, as it contains Red/System code. The interpreter runs the other ones."
]

#system [
	#if OS = 'Windows [
		monitor-info!: alias struct! [
			size		[integer!]
			full-left	[integer!]						;-- the whole screen
			full-top	[integer!]
			full-right	[integer!]
			full-bottom	[integer!]
			left		[integer!]						;-- without the bar of the system
			top			[integer!]
			right		[integer!]
			bottom		[integer!]
			flags		[integer!]
		]

		#import [
			"user32.dll" stdcall [
				GetMonitorInfo: "GetMonitorInfoW" [
					monitor	[handle!]
					info	[monitor-info!]
					return: [logic!]
				]
			]
		]
	]
]

try-red-bridge: context [
	printer: none										;-- function that receives each printed text
	reader:	 none										;-- function that asks a line to the user
	sources: none										;-- code of the components: [name text ...]
	page?:	 system/platform = 'Web						;-- the app is a page, else a window of the system

	forward: func [
		"Internal Use Only"
		text  [string!]									;-- valid during the call only
		line? [logic!]									;-- a new line follows the text
	][
		if :printer [do [printer text line?]]
	]

	start-app: func [
		"Loads the components of the app, then runs it"
		files	 [block!]								;-- [name text ...] in the order of their dependencies
		contents [object!]								;-- examples and lessons
		/local folder code name source
	][
		system/build/config/build-prefix: none			;-- folders of the computer that compiled the app
		system/build/config/build-basename: none
		unless page? [									;-- the files of the scripts have their own folder
			folder: append copy system/options/cache %Try-Red/
			make-dir/deep folder
			change-dir folder
		]
		sources: files
		code: make block! 200
		foreach [name source] files [
			append code skip load to string! source 2	;-- without the header
		]
		do bind compose/only [
			try-red: context (code)
			try-red/pages/start (contents)
			try-red/pages/handle-events
		] make-library
	]

	make-library: function [
		"Copies the words of Red with their values: the app uses its own ones, the scripts can change the others"
		return: [object!]
	][
		words: make block! 2000
		spec: make block! 4000
		foreach word words-of system/words [
			if value? word [
				append words word
				repend spec [to set-word! word none]
			]
		]
		library: make object! spec
		foreach word words [set in library word get word]
		library
	]

	#either config/OS = 'Web [
		has-finger?: routine [
			"Asks to the browser whether the user points with a finger"
			return: [logic!]
			/local
				answer [js-ref!]
				result [logic!]
		][
			answer: js-match-media "(pointer: coarse)"
			result: js-get-matches answer
			js/release answer
			result
		]

		show-address: routine [
			"Changes the address of the page, without a visit"
			address	[string!]							;-- relative to the current one
			/local
				size [integer!]
		][
			size: -1
			js-replace-state null "" unicode/to-utf8 address :size
		]
	][
		has-finger?: func [return: [logic!]][no]
		show-address: func ["Does nothing: only a page has an address" address [string!]][]
	]

	;-- Places are the ones of the screen. A page is a screen of its own.

	#either config/OS = 'Windows [
		find-content: routine [
			"Returns the place of the content of a window"
			window	[object!]
			/local
				handle [handle!]
				point  [tagPOINT value]
				scale  [float32!]
		][
			handle: gui/face-handle? window
			point/x: 0
			point/y: 0
			gui/ClientToScreen handle point
			scale: (as float32! gui/window-dpi handle) / as float32! 96.0
			SET_RETURN((point2D/push (as float32! point/x) / scale (as float32! point/y) / scale))
		]

		find-area: routine [
			"Returns the place and the size of the screen that shows a window, without the bar of the system"
			window	[object!]							;-- not shown yet: the main screen
			/local
				monitor [handle!]
				info	[monitor-info! value]
				scale	[float32!]
				x		[integer!]
				y		[integer!]
				area	[red-block!]
		][
			x: 0
			y: 0
			monitor: gui/MonitorFromWindow gui/face-handle? window 1	;-- MONITOR_DEFAULTTOPRIMARY
			gui/GetDpiForMonitor monitor 0 :x :y
			scale: (as float32! x) / as float32! 96.0
			info/size: size? monitor-info!
			GetMonitorInfo monitor info
			area: block/push-only* 2
			point2D/make-in area (as float32! info/left) / scale (as float32! info/top) / scale
			x: info/right - info/left
			y: info/bottom - info/top
			point2D/make-in area (as float32! x) / scale (as float32! y) / scale
			SET_RETURN(area)
		]

		attach-window: routine [
			"Keeps a window above the one of the app, unless it already has an owner"
			window	[object!]
			main	[object!]
			/local
				handle [handle!]
		][
			handle: gui/face-handle? window
			if null? gui/GetWindow handle GW_OWNER [
				gui/SetWindowLong handle GWL_HWNDPARENT as-integer gui/face-handle? main
			]
		]
	][
		find-content: func [window [object!] return: [pair! point2D!]][window/offset]
		find-area: func [window [object!] return: [block!]][reduce [0x0 system/view/screens/1/size]]
		attach-window: func ["Does nothing: the page is always under the other windows" window [object!] main [object!]][]
	]

	start: routine [][
		printed-text: ALLOC_TAIL(root)
		printed-text/header: TYPE_UNSET
		dyn-print/add as int-ptr! :forward-red as int-ptr! :forward-rs
	]
]

ask: func [
	"Prompt the user for input"
	question [string!]
	/hide			"Shows stars instead of the characters"
	/history		"Specify the history block"
		blk  [block!]
	return:  [string!]
][
	do [try-red-bridge/reader question hide blk]
]

input: func ["Wait for console user input" return: [string!]][ask ""]

#system [
	#if OS = 'Web [
		#import [
			"global" js [
				js-match-media:	"matchMedia" [query [c-string!] return: [js-ref!]]
				js-get-matches:	".matches"	 [answer [js-ref!] return: [logic!]]
				js-replace-state: "history.replaceState" [state [js-ref!] title [c-string!] address [c-string!]]
			]
		]
	]

	printed-text: as red-value! 0						;-- string for the texts printed by Red/System code

	forward-red: func [
		text  [red-string!]
		line? [logic!]
	][
		with [red][
			if any [
				stack/ctop + 60 >= stack/c-end			;-- not enough room left for the Red code of the console
				stack/top + 80 >= stack/a-end
			][
				fire [TO_ERROR(internal stack-overflow)]
			]
		]
		#call [try-red-bridge/forward text line?]
	]

	forward-rs: func [
		text  [c-string!]
		size  [integer!]
		line? [logic!]
		/local
			str [red-string!]
	][
		str: as red-string! printed-text
		if negative? size [size: length? text]
		either TYPE_OF(str) = TYPE_STRING [
			string/rs-reset str
			unicode/load-utf8-buffer text size GET_BUFFER(str) null yes
		][
			str/header: TYPE_UNSET
			str/node: unicode/load-utf8-buffer text size null null yes
			str/head: 0
			str/cache: null
			str/header: TYPE_STRING
		]
		forward-red str line?
	]
]
