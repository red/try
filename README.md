# Try Red

The page of `try.red-lang.org`. Visitors write Red code in an editor, run it, and talk to it from a console. The page also has 43 examples and 161 lessons: a tour of Red in eleven chapters, and a track for each of four other languages.

## In brief

* The whole page is a Red program, made with View, VID and Draw. It has no HTML or JavaScript code of its own.
* The toolchain compiles it to one file, `index.html` (1.26 MB, 860 KB once compressed by the server).
* The site is this single file. It needs no server program and no other file.

## Build

The toolchain needs the target `Web`. Run this command in this folder:

```
redc -r -t Web -o index.html try-red.red
```

`try-red.red` includes three files of Red's console (`help.red`, `engine.red`, `auto-complete.red`). It takes them from [Red's sources](https://github.com/red/red), in a folder `red` beside this one. If yours are elsewhere, change the paths at the head of `try-red.red`.

The same files also make a [program for Windows](#program-for-windows).

Search engines and the previews of links can show the title and the description of the page. They come from the fields `Title:` and `Purpose:` in the header of `try-red.red`. Its field `Version:` gives the number beside the name of the site, in the bar. See also [Publish a new version](#publish-a-new-version).

## Put it online

Copy `site/index.html` to the root of the site.

* **HTTPS** is needed to copy text from the page, to paste with the mouse, and for the example that uses the camera.
* **Compression:** let the server compress HTML files. The download is then a third smaller.
* **Missing files:** the server must answer "not found" (404) for them, as most servers do.
* **Browsers:** Chrome and Edge 137, Firefox 153, Safari 27, or later. Older ones show a message.

## Program for Windows

Run this command in this folder:

```
redc -r -t Windows try-red.red
```

It makes `try-red.exe`, a single file of 1.8 MB. It needs no installation, and it looks like the page. What differs:

* **Windows of the scripts:** they are normal windows. They open over their place in the app, and follow it when it moves.
* **Files:** what the browser keeps for the page is here in a folder, `%APPDATA%\Red\Try-Red`: the changed examples, the finished lessons, the chosen look, and the files written by the scripts.
* **Addresses:** the words of the table below go on the command line. For example, `try-red clock run` opens the clock and runs it.
* **Texts:** a few sentences speak of the browser in the page, and of the computer in the program. The code chooses them with `config/OS`, or with `try-red-bridge/page?` while it runs.

## Addresses

| Address | What it shows |
|---|---|
| `?clock` | An example, by the name of its file |
| `?clock&run` | The same, already running |
| `?python` | The tutorials, with the lessons of a language: `javascript`, `python`, `php`, `java` or `kung-fu` |
| `?examples`, `?tutorials`, `?changelog` | A page |

The address follows the visitor from page to page, so it can be copied and shared.

## Light and dark looks

The switch at the right of the bar changes the look of the page. At the first visit, the page takes the look that the browser prefers.

All the colors are in one table, at the head of `src/theme.red`. Each line has a name, a value for the light look, and a value for the dark one. The components only use the names.

In the dark look, the window of the app has the flag `dark`, so its menus are dark too. The windows opened by the scripts stay light in both looks.

## Copy and paste

The editor and the console have a menu under the right mouse button. Ctrl+click on a Mac and a long press on a phone open it too. When the visitor chooses **Paste** there, the browser can ask for their permission first. `Ctrl+V` needs none.

## What is kept

The browser of the visitor keeps the changes made to the examples, the files written by the scripts, and the chosen look. **Reset** gives the original code of an example back. Nothing is sent to the site.

An endless loop in a script blocks the page, as it does in JavaScript. The visitor can then load the page again: the changed code is still there, and it does not start by itself.

The page also waits while a script reads an address. If the other site is slow, "Stop" only works once its answer has arrived. Two examples read other sites: "Last commits" (`api.github.com`) and "Puppy finder" (`dog.ceo`). So does the lesson "Data from the web" (`en.wikipedia.org` and `api.open-meteo.com`).

## Folders

| Place | Content |
|---|---|
| `try-red.red` | The main script: it puts the other files in the page |
| `try-red.ico` | The icon of the page, for the tab of the browser. The page also shows it while it loads |
| `src/` | The components of the page, one file for each |
| `examples/` | The scripts, their list `catalog.red`, and their pictures `pictures.webp` |
| `tutorials/` | The lessons: one file in `tour/` for each chapter of the tour, and one file for each language |
| `changelog.red` | The changes of each version, for the page "Changelog" |
| `site/` | The page, made by the build. This folder is not in the repository |

`src/bridge.red` is compiled. It connects `print` and `ask` to the console of the page. The other components are interpreted: the page contains them as texts, and the example "This page" shows them.

| Component | Role |
|---|---|
| `theme` | Colors of the two looks, and fonts |
| `art` | Logo, icons, and pictures of the chapters and languages |
| `kit` | Buttons, cards and scrolled areas |
| `day-night` | The switch between the two looks |
| `prose` | Texts with bold, code and links |
| `highlighter` | The four colors of Red code, found with Parse |
| `text-pane` | Text engine of the editor and of the console |
| `runner` | Runs the scripts, and gives each one a clean world |
| `console`, `editor`, `stage` | The three parts used by a script |
| `document` | Lists and texts that scroll |
| `floor` | The blocks and the tower of the home page |
| `gallery`, `lessons`, `home`, `changelog` | Content of the four pages |
| `pages` | Places of all the parts, for each size of the window |

## Add an example

1. Put the script in `examples/`. A window of 510x360 pixels fits next to the editor. When a script shows a text, a list or a drawing of any size, give the flag `resize` to its window, and let its faces follow the size of the window: `examples/page.red` does it with `react`. Such a window can be larger than 510x360: the page makes it smaller on a small screen.
2. Describe it in `examples/catalog.red`, which is written in a small dialect:

```red
script %hello.red #include-binary %examples/hello.red
	title "Hello, world"
	about "Print, compute, repeat"
	notes {`print` accepts a block, and evaluates it.}
	try {now/weekday}
	icon [pen off fill-pen red box 0x0 52x40]
```

| Word | Meaning |
|---|---|
| `title` | Name in the list |
| `about` | A few words under the name |
| `notes` | Text above the editor. It accepts `*bold*`, `_italic_`, `` `code` `` and `[links](https://...)` |
| `try` | A line that the visitor can send to the console with a click. Several are accepted. Keep them under 30 characters: a small phone hides a longer one |
| `icon` | Draw commands for a picture of 52x40 pixels |

Only `title` and `about` are required. Without `icon`, the picture comes from `pictures.webp`. This file has 8 pictures of 104x80 pixels per row. The word `pictures`, at the head of the catalog, gives their names in order.

## Add a lesson

A lesson is a block in one of the files of `tutorials/`. The word `chapter` starts each file, then the lessons follow:

```red
chapter steps "First steps" "Values, words and decisions"

lesson "Talk to Red" "Values and words, in the console" [
	step "Say hello"
		"Click on the line:"
		try {print "Hello"}
		code {
			Red [Title: "Hello"]

			print "Hello"
		}
		task "Change the text, then run it again."
]
```

| Word | Meaning |
|---|---|
| `chapter` | The name of a picture (see `chapters` in `src/art.red`), a title, and a few words under it |
| `lesson` | A title, a few words under it, and the steps |
| `step` | Starts a new page of the lesson |
| a string | A text, with the same marks as `notes` |
| `try` | Code that runs in the console with a click |
| `code` | A script for the editor |
| `in` | The same code in another language: `in "Python" {...}` |
| `task` | Something to do for the reader |

A step has one `code` at most. A step without `code` leaves the script of the previous step in the editor.

The browser of the visitor keeps the titles of the finished lessons. So a lesson with a new title becomes unfinished again.

A new file needs its line in `try-red.red`, in the object `tour`: a word, then `#include`. The toolchain does not include a file in a plain block.

On a screen of 1440 pixels, the editor shows lines of 57 characters without a scroll bar in a lesson, and 65 in an example. A tab counts for four.

A window of 440x365 pixels fits next to the editor in a lesson. When it shows a text, a list or a drawing of any size, let the visitor resize it, if one or two more lines are enough:

```red
view/flags [
	list: text-list 200x160 react [face/size: face/parent/size - 20]
] 'resize
```

If the window has fields with `on-change`, write `on-resize [list/size: face/size - 20]` for the window instead of `react`. On Windows, a reaction stops the `on-change` events of the fields.

On a phone, a window with the flag `resize` becomes as narrow as the page. Its widgets of a fixed size must fit in 310 pixels, and the other ones follow the window. The other windows keep their size: one that is too large for the screen is shown smaller. The test `phones` starts the windows on a small phone, and tells what is cut.

## Publish a new version

1. Raise the field `Version:` in the header of `try-red.red`.
2. Describe the changes at the head of `changelog.red`: the same number, the date, and a short text for each change. The texts accept the same marks as `notes`, and a link such as `[Snake](?snake)` opens an example.
3. Build the page, then copy it to the site.

```red
0.1.1 26-Dec-2026 [
	{[Picosheet](?picosheet): the numbers of the rows are centered, and level with their cells.}
]
```

## Licenses

The code of the page is under the Boost Software License. The examples keep the names of their authors and their licenses.
