Red [
	Title:   "Try Red"
	Purpose: {Try the Red programming language in your browser: a code editor, a live console, 43 examples, a tour of 77
		lessons, and tracks for those who know JavaScript, Python, PHP or Java.}
	Author:  "Nenad Rakocevic"
	File:	 %try-red.red
	Icon:	 %try-red.ico
	Tabs:	 4
	Version: 0.1.12
	Needs:	 [View JSON CSV WebP]
	Config:	 [gui-console?: yes red-help?: yes]
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

;-- The page:			 redc -r -t Web -o site/index.html try-red.red
;-- Program for Windows: redc -r -t Windows try-red.red
;-- All the paths, here and in the other files, start from the folder of this script.

#include %src/bridge.red

;-- Parts of the Red consoles, from the sources of Red in the folder beside this one

#include %../red/environment/console/help.red
#include %../red/environment/console/engine.red
#include %../red/environment/console/auto-complete.red

;-- Examples and lessons

try-red-contents: context [
	version:	select second load #include-binary %try-red.red to set-word! 'Version	;-- from the header of this file
	examples:	#include %examples/catalog.red
	tour:		context [								;-- its chapters, in their order
		first-steps:	#include %tutorials/tour/first-steps.red
		blocks:			#include %tutorials/tour/blocks.red
		functions:		#include %tutorials/tour/functions.red
		values:			#include %tutorials/tour/values.red
		windows:		#include %tutorials/tour/windows.red
		pictures:		#include %tutorials/tour/pictures.red
		reactions:		#include %tutorials/tour/reactions.red
		dialects:		#include %tutorials/tour/dialects.red
		data:			#include %tutorials/tour/data.red
		projects:		#include %tutorials/tour/projects.red
		take-red:		#include %tutorials/tour/take-red.red
	]
	javascript:	#include %tutorials/javascript.red
	python:		#include %tutorials/python.red
	php:		#include %tutorials/php.red
	java:		#include %tutorials/java.red
	versions:	#include %changelog.red
]

;-- The sources of the app are in the program as they are written, and run by the interpreter

try-red-bridge/start-app [
	theme		#include-binary %src/theme.red
	art			#include-binary %src/art.red
	kit			#include-binary %src/kit.red
	day-night	#include-binary %src/day-night.red
	prose		#include-binary %src/prose.red
	highlighter	#include-binary %src/highlighter.red
	text-pane	#include-binary %src/text-pane.red
	runner		#include-binary %src/runner.red
	console		#include-binary %src/console.red
	editor		#include-binary %src/editor.red
	document	#include-binary %src/document.red
	stage		#include-binary %src/stage.red
	floor		#include-binary %src/floor.red
	gallery		#include-binary %src/gallery.red
	lessons		#include-binary %src/lessons.red
	home		#include-binary %src/home.red
	changelog	#include-binary %src/changelog.red
	pages		#include-binary %src/pages.red
] try-red-contents
