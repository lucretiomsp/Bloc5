"Phase 5 playground (text and image). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-05-text-image.md and says what you should see.
 Load the Bloc5 package first. Close the window before running the next block.
 The image blocks need no file: B5ImageExamples new gradient is a 64 by 64 picture made in code
 (red grows to the right, green grows down)."


"=== 1. Text: fill, size and font ===
Expected: 'Hola Bloc5' in big red letters, and under it a small blue Courier line."
| space |
space := B5Space new.
space addChild: ((B5Text string: 'Hola Bloc5' at: 50 @ 80)
		 textSize: 64;
		 fill: Color red;
		 yourself).
space addChild: ((B5Text string: 'small Courier line' at: 50 @ 200)
		 textFont: 'Courier';
		 textSize: 20;
		 fill: Color blue;
		 yourself).
space show.


"=== 2. textAlign: left / center / right ===
Expected: a thin gray vertical line at x=300 and three words on it. 'left' starts at the line,
'center' is centered on the line, 'right' ends at the line."
| space |
space := B5Space new.
space addChild: (B5Rect new mode: #corner; fill: Color lightGray; at: 299 @ 0 size: 2 @ 600; yourself).
#( left center right ) withIndexDo: [ :each :index |
	space addChild: ((B5Text string: each asString at: 300 @ (index * 120))
			 textSize: 40;
			 textAlign: each;
			 fill: Color blue;
			 yourself) ].
space show.


"=== 3. textAlign: vertical (top / center / bottom / baseline) ===
Expected: a thin gray horizontal line at y=300 and four words on it, side by side.
'top' hangs under the line, 'center' is cut by it, 'bottom' sits on it,
'baseline' sits on it with the letters that go down (g, y) below it."
| space |
space := B5Space new.
space addChild: (B5Rect new mode: #corner; fill: Color lightGray; at: 0 @ 299 size: 600 @ 2; yourself).
#( top center bottom baseline ) withIndexDo: [ :each :index |
	space addChild: ((B5Text string: (each , 'gy') at: (index * 140 - 70) @ 300)
			 textSize: 32;
			 textAlign: #left vertical: each;
			 fill: Color red;
			 yourself) ].
space show.


"=== 4. textStyle and textLeading ===
Expected: left, four lines in 40 pt with a wide leading (70). Right, the same words each in
its own style: normal, italic, bold, bold italic."
| space block |
space := B5Space new.
block := B5Text string: 'normal' , String lf , 'italic' , String lf , 'bold' , String lf , 'boldItalic' at: 30 @ 40.
block textSize: 40; textLeading: 70.
space addChild: block.
#( normal italic bold boldItalic ) withIndexDo: [ :each :index |
	space addChild: ((B5Text string: each asString at: 330 @ (index * 70 - 30))
			 textSize: 40;
			 textStyle: each;
			 fill: Color orange;
			 yourself) ].
space show.


"=== 5. A box: wrap by WORD and by CHAR ===
Expected: the same sentence in two 200 wide boxes (the outlines are drawn). Left breaks between
words, right breaks anywhere. The third box is only 70 high, so it shows the lines that fit."
| space sentence |
space := B5Space new.
sentence := 'The quick brown fox jumps over the lazy dog'.
{ B5Text new text: sentence; textSize: 22; at: 20 @ 20 size: 170 @ 300; yourself.
  B5Text new text: sentence; textSize: 22; textWrap: #char; at: 220 @ 20 size: 170 @ 300; yourself.
  B5Text new text: sentence; textSize: 22; at: 420 @ 20 size: 170 @ 70; yourself } do: [ :text |
	space addChild: (B5Rect new mode: #corner; noFill; stroke: Color lightGray; strokeWeight: 1; at: text anchor size: text maxWidth @ (text maxHeight min: 300); yourself).
	space addChild: text ].
space show.


"=== 6. textWidth, textAscent, textDescent, textBounds ===
Expected: a text with a red rectangle that is exactly its bounds, a green line as long as
textWidth: of the word 'Hello' under the first word, and the numbers printed in the Transcript."
| space text |
space := B5Space new.
text := B5Text string: 'Hello world' at: 80 @ 200.
text textSize: 60.
space addChild: (B5Rect new mode: #corner; noFill; stroke: Color red; strokeWeight: 2; at: text textBounds origin size: text textBounds extent; yourself).
space addChild: text.
space addChild: (B5Rect new mode: #corner; fill: Color green; at: 80 @ 300 size: (text textWidth: 'Hello') @ 6; yourself).
Transcript show: 'bounds ', text textBounds printString, ' ascent ', text textAscent printString, ' descent ', text textDescent printString, ' width of Hello ', (text textWidth: 'Hello') printString; cr.
space show.


"=== 7. imageMode: corner / center / corners ===
Expected: three copies of the gradient. Left: its top left corner at (50, 50), 150 wide.
Middle: CENTER, centered on (300, 125). Bottom: CORNERS, from (50, 300) to (250, 450), stretched."
| space examples corner center corners |
space := B5Space new.
examples := B5ImageExamples new.
corner := examples gradient.
corner at: 50 @ 50 size: 150 @ 150.
center := examples gradient.
center mode: #center; at: 300 @ 125 size: 150 @ 150.
corners := examples gradient.
corners mode: #corners; at: 50 @ 300 size: 250 @ 450.
space addChild: corner; addChild: center; addChild: corners.
space show.


"=== 8. tint and noTint ===
Expected: four gradients. Plain, tinted red, tinted half transparent blue, and the last one
tinted green then noTint (back to plain). The source pixels are never changed."
| space examples tints |
space := B5Space new.
examples := B5ImageExamples new.
tints := { nil. Color red. Color blue alpha: 0.5. Color green }.
tints withIndexDo: [ :each :index |
	| image |
	image := examples gradient.
	each ifNotNil: [ image tint: each ].
	index = 4 ifTrue: [ image noTint ].
	image at: (index * 140 - 120) @ 200 size: 120 @ 120.
	space addChild: image ].
space show.


"=== 9. filter: gray, invert, threshold, posterize, blur, erode ===
Expected: six copies of the gradient in two rows, each with one filter."
| space examples |
space := B5Space new.
examples := B5ImageExamples new.
#( gray invert threshold posterize blur erode ) withIndexDo: [ :each :index |
	| image |
	image := examples gradient.
	image filter: each.
	image at: (20 + (index - 1 \\ 3 * 190)) @ (60 + (index - 1 // 3 * 250)) size: 170 @ 170.
	space addChild: image ].
space show.


"=== 10. Filters with a parameter, and a chain ===
Expected: left, a threshold at 0.3 (more white). Middle, posterize with 2 levels (8 colors).
Right, a chain: gray, then blur of radius 3, then inverted."
| space examples left middle right |
space := B5Space new.
examples := B5ImageExamples new.
left := examples gradient.
left filter: #threshold with: 0.3.
middle := examples gradient.
middle filter: #posterize with: 2.
right := examples gradient.
right filter: (B5ImageFilter gray , (B5ImageFilter blur: 3) , B5ImageFilter invert).
{ left. middle. right } withIndexDo: [ :each :index |
	each at: (index * 190 - 170) @ 200 size: 170 @ 170.
	space addChild: each ].
space show.


"=== 11. mask ===
Expected: a black background and the gradient seen through a round hole (the rest is hidden)."
| space image hole |
space := B5Space new.
space background: Color black.
image := B5ImageExamples new gradient.
hole := B5Image width: 64 height: 64.
0 to: 63 do: [ :x |
	0 to: 63 do: [ :y |
		((x - 32) squared + (y - 32) squared) < 900 ifTrue: [ hole colorAt: x @ y put: Color black ] ] ].
image mask: hole.
image at: 150 @ 150 size: 300 @ 300.
space addChild: image.
space show.


"=== 12. Pixels: colorAt:put:, copyFrom: and copy:of:to: ===
Expected: left, a picture drawn pixel by pixel (diagonal white line over the gradient).
Middle, copyFrom: of its top left quarter. Right, that quarter pasted, scaled, into a blank picture."
| space original quarter blank |
space := B5Space new.
original := B5ImageExamples new gradient.
0 to: 63 do: [ :i | original colorAt: i @ i put: Color white ].
quarter := original copyFrom: (0 @ 0 corner: 32 @ 32).
blank := B5Image width: 64 height: 64.
blank copy: (0 @ 0 corner: 32 @ 32) of: original to: (0 @ 0 corner: 64 @ 64).
original at: 20 @ 200 size: 180 @ 180.
quarter at: 210 @ 200 size: 180 @ 180.
blank at: 400 @ 200 size: 180 @ 180.
space addChild: original; addChild: quarter; addChild: blank.
space show.


"=== 13. saveTo: and fromFilePath: (a round trip) ===
Expected: two identical gradients. The right one was saved as a PNG in a temporary file,
loaded again, and the file is deleted. Its path is printed in the Transcript."
| space image file loaded |
space := B5Space new.
image := B5ImageExamples new gradient.
file := FileReference newTempFilePrefix: 'b5image' suffix: '.png'.
image saveTo: file.
Transcript show: 'saved to ', file fullName; cr.
loaded := B5Image fromFilePath: file fullName.
file ensureDelete.
image at: 100 @ 200 size: 180 @ 180.
loaded at: 320 @ 200 size: 180 @ 180.
space addChild: image; addChild: loaded.
space show.


"=== 14. Text and image together, rotated as a group (B5Group replaces push/pop) ===
Expected: a gradient with a caption under it, both turned 15 degrees together."
| space group picture caption |
space := B5Space new.
picture := B5ImageExamples new gradient.
picture at: 200 @ 150 size: 200 @ 200.
caption := B5Text string: 'my picture' at: 300 @ 380.
caption textSize: 28; textAlign: #center; fill: Color darkGray.
group := B5Group with: { picture. caption }.
group rotate: 15.
space addChild: group.
space show.
