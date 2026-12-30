Red [
	Title:   "Logo and icons, made with Draw"
	File:	 %art.red
	Tabs:	 4
	Rights:  "Copyright (C) 2026 Red Foundation. All rights reserved."
	License: {
		Distributed under the Boost Software License, Version 1.0.
		See https://github.com/red/red/blob/master/BSL-License.txt
	}
]

art: context [
	;-- The tower of Red, in a square of 100 pixels: three blocks and a peg
	logo: [
		[
			pen off
			fill-pen linear 255.70.50 235.10.10 200.0.8 (30, 45) (70, 80) polygon (7.1, 60) (50, 43) (92.9, 60) (50, 76.5)
			fill-pen linear 190.6.10 255.24.10 (7, 60) (50, 76) polygon (7.1, 60) (50, 76.5) (50, 93.2) (7.1, 75.6)
			fill-pen linear 160.4.8 96.0.28 (50, 76) (93, 60) polygon (50, 76.5) (92.9, 60) (92.9, 75.6) (50, 93.2)
			pen 255.190.180.60 line-width 0.6 fill-pen off
			line (7.4, 60.1) (50, 76.5) (92.6, 60.1) line (50, 76.5) (50, 93)
		]
		[
			pen off
			fill-pen linear 255.70.50 235.10.10 200.0.8 (35, 30) (65, 58) polygon (21.5, 42) (50, 30.5) (78.6, 42) (50, 52.9)
			fill-pen linear 190.6.10 255.24.10 (21, 42) (50, 53) polygon (21.5, 42) (50, 52.9) (50, 70.2) (21.5, 58.7)
			fill-pen linear 160.4.8 96.0.28 (50, 53) (78, 42) polygon (50, 52.9) (78.6, 42) (78.6, 58.7) (50, 70.2)
			pen 255.190.180.60 line-width 0.6 fill-pen off
			line (21.8, 42.1) (50, 52.9) (78.3, 42.1) line (50, 52.9) (50, 70)
		]
		[
			pen off
			fill-pen linear 255.70.50 235.10.10 200.0.8 (40, 20) (60, 34) polygon (35.3, 25.6) (50, 19.4) (64.8, 25.6) (50, 31.1)
			fill-pen linear 190.6.10 255.24.10 (35, 26) (50, 31) polygon (35.3, 25.6) (50, 31.1) (50, 47.6) (35.3, 41.3)
			fill-pen linear 160.4.8 96.0.28 (50, 31) (65, 26) polygon (50, 31.1) (64.8, 25.6) (64.8, 41.3) (50, 47.6)
			pen 255.190.180.60 line-width 0.6 fill-pen off
			line (35.6, 25.7) (50, 31.1) (64.5, 25.7) line (50, 31.1) (50, 47.4)
			pen off
			fill-pen 92.0.10 ellipse (43.8, 23.4) (12.4, 4.4)
		]
		[
			pen off
			fill-pen linear 150.108.40 236.204.128 214.172.92 150.106.44 (44.8, 0) (55, 0)
			box (44.8, 7.8) (55, 25.4) ellipse (44.8, 23.6) (10.2, 3.6)
			fill-pen 240.214.158 ellipse (44.8, 6) (10.2, 3.6)
		]
	]

	;-- Icons in a square of 16 pixels, painted with the current colors
	icons: #[
		run:	  [pen off polygon (4.5, 2.5) (13.5, 8) (4.5, 13.5)]
		stop:	  [pen off box (4, 4) (12, 12) 1.5]
		reset:	  [fill-pen off line-width 1.6 line-cap round arc (8, 8.5) (5, 5) -60 300 line (10.6, 1.6) (10.6, 4.4) (7.8, 4.6)]
		clear:	  [
			fill-pen off line-width 1.6 line-cap round line (3.5, 4.5) (12.5, 4.5)
			line (6.5, 4) (6.5, 2.6) (9.5, 2.6) (9.5, 4) line (4.6, 4.8) (5.2, 13.2) (10.8, 13.2) (11.4, 4.8)
		]
		back:	  [fill-pen off line-width 1.8 line-cap round line-join round line (9.8, 3.6) (5.4, 8) (9.8, 12.4)]
		next:	  [fill-pen off line-width 1.8 line-cap round line-join round line (6.2, 3.6) (10.6, 8) (6.2, 12.4)]
		down:	  [fill-pen off line-width 1.8 line-cap round line-join round line (3.6, 6.2) (8, 10.6) (12.4, 6.2)]
		up:		  [fill-pen off line-width 1.8 line-cap round line-join round line (3.6, 9.8) (8, 5.4) (12.4, 9.8)]
		check:	  [fill-pen off line-width 2 line-cap round line-join round line (3.4, 8.6) (6.6, 11.6) (12.6, 4.6)]
		prompt:	  [
			fill-pen off line-width 1.8 line-cap round line-join round
			line (3, 4) (7, 8) (3, 12) line (8.5, 12.4) (13, 12.4)
		]
		code:	  [
			fill-pen off line-width 1.7 line-cap round line-join round
			line (5.4, 4) (1.8, 8) (5.4, 12) line (10.6, 4) (14.2, 8) (10.6, 12)
		]
	]

	;-- Pictures of the chapters of the tour, in the same square
	chapters: #[
		steps:	   [line (3, 4) (7, 8) (3, 12) line (8.5, 12.4) (13, 12.4)]
		blocks:	   [line (5.4, 2.6) (2.6, 2.6) (2.6, 13.4) (5.4, 13.4) line (10.6, 2.6) (13.4, 2.6) (13.4, 13.4) (10.6, 13.4) circle (8, 8) 1.4]
		functions: [box (4.6, 3.6) (11.4, 12.4) 1.6 line (0.8, 8) (4.6, 8) line (11.4, 8) (15.2, 8) line (13.2, 6) (15.2, 8) (13.2, 10)]
		values:	   [line (2, 8.2) (8.2, 2) (14, 2) (14, 7.8) (7.8, 14) (2, 8.2) circle (11, 5) 1.2]
		windows:   [box (1.8, 2.8) (14.2, 13.2) 1.8 line (1.8, 6.2) (14.2, 6.2) line (4.6, 9.8) (8.4, 9.8)]
		pictures:  [box (1.8, 2.8) (14.2, 13.2) 1.8 circle (5.4, 6.4) 1.2 line (2.4, 12.4) (6.6, 9) (8.6, 10.6) (11.4, 7.6) (14, 10.2)]
		reactions: [polygon (9, 1.6) (3.6, 9) (7.4, 9) (6.8, 14.4) (12.4, 6.8) (8.6, 6.8)]
		dialects:  [line (5.4, 14.2) (5.4, 11.4) (2, 11.4) (2, 2.4) (14, 2.4) (14, 11.4) (8.6, 11.4) (5.4, 14.2) line (5, 5.6) (11, 5.6) line (5, 8.4) (9, 8.4)]
		data:	   [line (1.8, 13) (1.8, 3.4) (6.2, 3.4) (7.8, 5.4) (14.2, 5.4) (14.2, 13) (1.8, 13)]
		projects:  [box (1.8, 8.4) (7.4, 14) 0.8 box (8.6, 8.4) (14.2, 14) 0.8 box (5.2, 1.8) (10.8, 7.4) 0.8]
		home:	   [line (1.6, 8) (8, 2.2) (14.4, 8) line (3.6, 6.6) (3.6, 13.6) (12.4, 13.6) (12.4, 6.6) line (6.6, 13.4) (6.6, 9.8) (9.4, 9.8) (9.4, 13.4)]
	]

	draw-chapter: function [
		"Returns the picture of a chapter, for the middle of a circle at 26x20"
		name	[word!]
		return: [block!]
	][
		compose/deep/only either find languages name [
			[translate 14x8 [scale 0.6 0.6 (languages/:name)]]
		][
			[line-width 1.5 line-cap round line-join round translate (17.2, 11.2) [scale 1.1 1.1 (chapters/:name)]]
		]
	]

	;-- Pictures of the languages, in a square of 40 pixels
	languages: none

	make-languages: function [][
		letters: make font! [size: 15 weight: 700]
		small: make font! [size: 12 weight: 700]
		set 'languages make map! compose/deep [
			javascript: [pen off fill-pen 247.223.30 box 0x0 40x40 7 font (letters) pen 30.30.30 text (17, 14) "JS"]
			python:		[
				pen off fill-pen 55.118.171 box 0x0 40x40 7
				fill-pen 255.212.59 shape [
					move (37.95, 2.05) arc (40, 7) 7 7 0 sweep line (40, 33) arc (33, 40) 7 7 0 sweep
					line (7, 40) arc (2.05, 37.95) 7 7 0 sweep close
				]
				font (letters) pen white text (6, 4) "P" pen 38.70.110 text (20, 13) "y"
			]
			php:		[pen off fill-pen 119.123.180 box 0x0 40x40 7 font (small) pen white text (6, 11) "php"]
			java:		[
				pen off fill-pen 255.255.255 box 0x0 40x40 7
				fill-pen off pen 83.130.161 line-width 2.4 line-cap round
				arc (19, 23) (9, 8) 0 180 arc (29, 25) (4, 3.4) -80 160 line (11, 34.5) (27, 34.5) line (10, 22.5) (28, 22.5)
				pen 236.45.46 line-width 2.2 curve (17, 18) (10, 12) (24, 11) (18, 4) curve (23, 18) (19, 14) (28, 12) (24, 8)
			]
			kung-fu:	[
				pen off fill-pen 27.29.36 box 0x0 40x40 7
				fill-pen white circle (20, 20) 14
				fill-pen 27.29.36 shape [
					move (20, 6) arc (20, 34) 14 14 0 sweep arc (20, 20) 7 7 0 sweep arc (20, 6) 7 7 0
				]
				fill-pen white circle (20, 27) 2.2 fill-pen 27.29.36 circle (20, 13) 2.2
			]
		]
	]

	draw-logo: function ["Returns the drawing of the logo" offset [pair! point2D!] size [number!] return: [block!]][
		compose/deep/only [translate (offset) [scale (size / 100.0) (size / 100.0) (logo)]]
	]
]
