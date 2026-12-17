"Phase 5 fonts playground (loadFont). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-05-fonts.md and says what you should see.
 Change the paths to fonts you have: a .ttf, .otf or .ttc file. On macOS /Library/Fonts and
 /System/Library/Fonts hold many, on Linux /usr/share/fonts, on Windows C:/Windows/Fonts.
 Close the window before running the next block."


"=== 1. Which families can I use already? ===
Expected: the list of the family names Bloc knows, printed in the Transcript and shown in an inspector."
| names |
names := B5Space new availableFonts.
Transcript show: names size printString, ' families'; cr.
names inspect.


"=== 2. loadFont: one file, then textFont: ===
Expected: the sentence in the font of the file (here Open Sans), big, in dark blue.
If the file does not exist you get a B5FontLoadError that names the path."
| space font |
space := B5Space new.
font := space loadFont: '/Library/Fonts/OpenSans-Regular.ttf'.
space addChild: ((B5Text string: 'The quick brown fox' at: 40 @ 100)
		 textFont: font;
		 textSize: 56;
		 fill: Color blue darker;
		 yourself).
space addChild: ((B5Text string: font printString, ' - ', (font widthOf: 'The quick brown fox') printString, ' wide' at: 40 @ 200)
		 textSize: 16;
		 fill: Color gray;
		 yourself).
space show.


"=== 3. One family, several faces (regular, bold, italic) ===
Expected: three lines of the same family, one regular, one bold, one italic.
The bold and italic lines use the bold and italic files of the family, because they were loaded too."
| space font |
space := B5Space new.
font := space loadFont: '/Library/Fonts/OpenSans-Regular.ttf'.
space loadFont: '/Library/Fonts/OpenSans-Bold.ttf'.
space loadFont: '/Library/Fonts/OpenSans-Italic.ttf'.
#( normal bold italic ) withIndexDo: [ :each :index |
	space addChild: ((B5Text string: 'Open Sans ', each asString at: 40 @ (index * 100))
			 textFont: (font withEmphasis: each);
			 textSize: 48;
			 fill: Color black;
			 yourself) ].
space show.


"=== 4. A specimen of every font file in a directory ===
Expected: one line per family found in the directory, each written in its own font (at most 12 lines).
Files that are not fonts are skipped."
| space fonts |
space := B5Space new.
fonts := B5FontLoader new loadAllIn: '/Library/Fonts' asFileReference.
(fonts first: (12 min: fonts size)) withIndexDo: [ :font :index |
	space addChild: ((B5Text string: font family, ': Sphinx of black quartz' at: 20 @ (index * 45 - 25))
			 textFont: font;
			 textSize: 28;
			 fill: (Color h: index * 30 s: 0.8 v: 0.6);
			 yourself) ].
space show.


"=== 5. Compare the size and the width of fonts ===
Expected: the same word in Helvetica, Courier and the loaded font, each followed by a bar as wide as
the word (textWidth). The bar is a quick way to see how wide each design is."
| space loaded fonts |
space := B5Space new.
loaded := space loadFont: '/Library/Fonts/OpenSans-Regular.ttf'.
fonts := { 'Helvetica' asB5Font. 'Courier' asB5Font. loaded }.
fonts withIndexDo: [ :each :index | | font y |
	font := each withSize: 48.
	y := index * 120 - 60.
	space addChild: ((B5Text string: 'Wonderful' at: 40 @ y)
			 textFont: font;
			 fill: Color black;
			 yourself).
	space addChild: (B5Rect new mode: #corner; fill: Color red; at: 40 @ (y + 60) size: (font widthOf: 'Wonderful') @ 6; yourself) ].
space show.


"=== 6. A font that Bloc brings with it, written to a file and loaded ===
Expected: a line in Source Code Pro Italic. It shows how a font file is made and loaded, with no font of yours:
the file is written in a temporary directory and deleted."
| space file font |
space := B5Space new.
file := FileReference newTempFilePrefix: 'b5font' suffix: '.ttf'.
file binaryWriteStreamDo: [ :stream | stream nextPutAll: AeSourceCodePro_Italic fontContentsData ].
font := space loadFont: file.
file ensureDelete.
space addChild: ((B5Text string: 'loaded from a file: ', font family at: 40 @ 100)
		 textFont: (font withEmphasis: #italic);
		 textSize: 36;
		 yourself).
space show.


"=== 7. Errors are explicit ===
Expected: the Transcript prints the message of the B5FontLoadError. Nothing else is opened."
[ B5Font loadFrom: '/this/is/not/a/font.ttf' ]
	on: B5FontLoadError
	do: [ :error | Transcript show: error messageText; cr ].
