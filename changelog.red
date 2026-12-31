Red [
	Title: "What each version of Try Red brings"
	Notes: {
		Shown by the page "Changelog", the latest version first. Its number is the one of the field `Version:` in the header of
		%try-red.red. The texts accept the marks of %src/prose.red.
	}
]
[
	0.1.15 31-Dec-2026 [
		{Home: the blocks of the floor keep their places when the window changes size. Each new width shuffled them.}
		#if config/OS = 'Windows [
			{When you drag a border of the window, its content follows at once. Its parts moved one after the other, and the
				code and the console kept their old size until the end.}
		]
	]
	0.1.14 30-Dec-2026 [
		{Tutorials for [JavaScript](?javascript), [Python](?python), [PHP](?php) and [Java](?java): "What will surprise you" explains
			why the operators of Red have no priorities.}
		#if config/OS = 'Windows [
			{The window no longer lags behind the mouse when you drag it. Each page that you visited made it slower.}
			{After a click on the switch of look, code and links have the right colors in all the pages.}
		]
	]
	#if config/OS = 'Windows [
		0.1.13 30-Dec-2026 [
			{The wheel scrolls what is under the mouse, even if the option of Windows "Scroll inactive windows when hovering over them" is
				off.}
			{The title bar of the window keeps the look of the page. From the second click on the switch, it had the opposite one.}
			{Tutorials: a click on a language or on a chapter no longer shows the old list under the new one for a moment.}
		]
	]
	0.1.12 30-Dec-2026 [
		{Examples: all the "Try" lines are shown, on two or three rows when the console is narrow. Small windows and phones hid some of
			them.}
		{[Tile game](?tiles): `mix` in the console clicks on 999 random tiles.}
	]
	0.1.11 30-Dec-2026 [
		{Examples: the "Try" lines under the console appear when you click *Run*. Most of them gave an error before that.}
	]
	0.1.10 30-Dec-2026 [
		{Tutorials: each step works on its own. In nine lessons, some lines needed a word from a previous step, and gave an
			error.}
	]
	0.1.9 30-Dec-2026 [
		{Changelog: its introduction is gone.}
	]
	0.1.8 29-Dec-2026 [
		{Firefox: animations drawn in a loop with `do-events/no-wait` or `wait 0` are smooth. Some of them showed fewer than 25 pictures
			per second.}
	]
	0.1.7 28-Dec-2026 [
		{A new chapter in the tour of Red, *Everyday values*: five lessons about money, times, dates and web addresses.}
		{Editor and console: a price with its currency, such as `EUR$20`, has the color of the other values.}
	]
	0.1.6 27-Dec-2026 [
		#if config/OS = 'Windows [{Try Red is now a program for Windows too, made from the same code as the page.}]
		{Console: after Ctrl+A, the next key replaces the line that you are typing. It gave an error.}
		{*Stop* also ends a script that opens its window again and again.}
		{Editor and console: an emoji or a chess piece no longer covers its neighbors.}
		{The *Run* button of the result area no longer disappears when a small window becomes large.}
	]
	0.1.5 27-Dec-2026 [
		{A window or an alert opened by `on-down` no longer opens again at each click after it is closed.}
		{`send-event` opens the menu of a face when it sends `alt-down`.}
	]
	0.1.4 27-Dec-2026 [
		{Phones: a window that is too large for the screen is shown smaller, so nothing of it is hidden. [Picosheet](?picosheet),
			[Snake](?snake) and [Bricks](?bricks) are among them.}
		{[Palette](?palette): no more error beside a narrow console.}
		{The descriptions of the examples no longer repeat the names of the authors, which are in the code below.}
	]
	0.1.3 26-Dec-2026 [
		{Phones: the fields and buttons of the resizable windows are no longer cut, for example in "An address book".}
		{[Live coding](?livecode) and [Markdown viewer](?markdown): no more error when they start on a phone.}
		{[Paint](?paint): a longer slider for the width of the lines.}
	]
	0.1.2 26-Dec-2026 [
		{This page, with the changes of each version.}
		{Resizable windows in six more examples: [Curves](?curves), [Charts](?chart), [Spline](?spline), [Turtle](?turtle),
			[Draw with words](?sentence) and [Camera](?camera).}
		{Resizable windows in eleven lessons, such as "An address book" and "A program that talks".}
		{Editor: the scroll bar reaches the end of the long lines.}
		{A double click that makes a full-size window smaller no longer opens the tab behind it.}
	]
	0.1.1 26-Dec-2026 [
		{[Picosheet](?picosheet): the numbers of the rows are centered, and level with their cells.}
	]
	0.1.0 26-Dec-2026 [
		{First version with a number.}
		{New examples: [Flappy Red](?flappy), [2048](?2048) and [Text workshop](?richtext).}
		{The tour of Red has 72 lessons in ten chapters, from the first words to complete programs. "Vector balls" is among them.}
		{84 lessons for those who know JavaScript, Python, PHP or Java.}
		{Larger, resizable windows in ["This page"](?page) and eight other examples.}
		{A light look and a dark one.}
		{A menu to copy and paste, in the editor and in the console.}
		{[Bricks](?bricks): the ball is no longer trapped along a wall.}
		{[Snake](?snake): the game goes on while a key is held down.}
		{A list scrolls to the row that a script selects.}
	]
]
