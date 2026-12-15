"
I am a text, a la p5js **text()**. I am a B5Shape, so I have a B5Style, transformations, events and the shape messages. I show a string in the font, size, alignment, leading and wrap of the B5TextStyle of my style.

Pattern: **Composite + Strategy**. I am an element and each line of my text is a child (a Bloc text element), because a Bloc text element draws one line only. B5TextLayout decides the lines and where they go (asking the B5TextWrap and the B5HorizontalAlign and B5VerticalAlign strategies), and I only turn that layout into children. Every message that changes the text or its style ends in refreshText, the single place that rebuilds them.

p5js mapping:
- text(str, x, y) -> B5Text string: str at: x @ y, or text: and position:
- text(str, x, y, w, h) -> at:size: (or maxWidth: and maxHeight:)
- textFont(), textSize(), textStyle() -> textFont:, textSize:, textStyle: (the older fontName: and fontSize: do the same)
- textAlign(h, v) -> textAlign: and textAlign:vertical:
- textLeading(), textWrap() -> textLeading:, textWrap:
- textWidth(str), textAscent(), textDescent() -> textWidth:, textAscent, textDescent (textWidth is the width of my block)
- textBounds() -> textBounds
- fill(), noFill() -> fill:, noFill: (they color the glyphs; the background stays transparent)

Differences from p5js: the default vertical alignment is #top (not baseline), so position is the top left corner, as it always was. stroke: is kept in the style, but the outline of the glyphs is not drawn (deferred). loadFont() is deferred: a font is a family name Bloc knows.

position: is the anchor of the text, which the alignment decides how to place: with textAlign: #center the text is centered on it. position is the corner of the block and anchor the point you gave.

Usage:
```
| space hello box |
space := B5Space new.
hello := B5Text string: 'Hello' at: 100 @ 100.
hello textSize: 40; fill: Color red.
box := B5Text new text: 'one two three four'; at: 20 @ 200 size: 80 @ 200; yourself.
space addChild: hello; addChild: box.
space show.
```
"
Class {
	#name : 'B5Text',
	#superclass : 'B5Shape',
	#instVars : [
		'string',
		'maxWidth',
		'maxHeight',
		'anchor',
		'textLayout'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Text class >> string: aString at: aPoint [
	"p5js text(str, x, y)"

	^ self new
		  text: aString;
		  position: aPoint;
		  yourself
]

{ #category : 'positioning' }
B5Text >> anchor [
	"The point the alignment of the text is relative to: what position: was given (p5js x and y of text())"

	^ anchor
]

{ #category : 'positioning' }
B5Text >> at: aPoint size: aSizeOrPoint [
	"p5js text(str, x, y, w, h): the text at aPoint inside a box of that size, so it wraps and is cut at the box"

	| box |
	box := aSizeOrPoint asPoint.
	maxWidth := box x.
	maxHeight := box y.
	anchor := aPoint.
	self refreshText
]

{ #category : 'private' }
B5Text >> elementFor: aB5TextLine [
	"A Bloc text element that draws aB5TextLine with my font and fill"

	| element |
	element := BlTextElement new text:
		           (self textStyleObject font applyTo: (aB5TextLine string asRopedText foreground: style fill)).
	element labelMeasurement.
	element position: aB5TextLine origin.
	^ element
]

{ #category : 'style' }
B5Text >> fill: aColor [
	"p5js fill(color): the color of the glyphs"

	style fill: aColor.
	self refreshText
]

{ #category : 'style' }
B5Text >> fontEmphasis [
	"p5js textStyle(): the B5FontEmphasis (not textStyle, which is how p5js names the setter only)"

	^ self textStyleObject emphasis
]

{ #category : 'style' }
B5Text >> fontName [
	"The family of my font"

	^ self textStyleObject font family
]

{ #category : 'style' }
B5Text >> fontName: aStringOrFont [
	"The same as textFont:"

	self textFont: aStringOrFont
]

{ #category : 'style' }
B5Text >> fontSize [
	"The same as textSize"

	^ self textSize
]

{ #category : 'style' }
B5Text >> fontSize: aNumber [
	"The same as textSize:"

	self textSize: aNumber
]

{ #category : 'initialization' }
B5Text >> initialize [

	super initialize.
	string := ''.
	maxWidth := Float infinity.
	maxHeight := Float infinity.
	anchor := 0 @ 0.
	self mode: #corner.
	self clipChildren: false.
	self refreshText
]

{ #category : 'accessing' }
B5Text >> maxHeight [

	^ maxHeight
]

{ #category : 'accessing' }
B5Text >> maxHeight: aNumber [
	"The height of the box of p5js text(str, x, y, w, h): only the lines that fit are shown. Infinity for no box"

	maxHeight := aNumber.
	self refreshText
]

{ #category : 'accessing' }
B5Text >> maxWidth [

	^ maxWidth
]

{ #category : 'accessing' }
B5Text >> maxWidth: aNumber [
	"The width of the box of p5js text(str, x, y, w): the text wraps to it. Infinity for no box"

	maxWidth := aNumber.
	self refreshText
]

{ #category : 'style' }
B5Text >> noFill [
	"p5js noFill(): invisible glyphs"

	style noFill.
	self refreshText
]

{ #category : 'positioning' }
B5Text >> position: aPoint [
	"Place the anchor of the text at aPoint. The block is moved from there by the alignment"

	anchor := aPoint.
	super position: aPoint + textLayout anchorOffset
]

{ #category : 'positioning' }
B5Text >> positionX: aNumber [

	self position: aNumber @ anchor y
]

{ #category : 'positioning' }
B5Text >> positionY: aNumber [

	self position: anchor x @ aNumber
]

{ #category : 'private' }
B5Text >> rebuildBorder [
	"The outline of the glyphs (p5js stroke() on a text) is deferred, and a Bloc border would be a box around the whole text: nothing is drawn"

	^ self
]

{ #category : 'private' }
B5Text >> refreshText [
	"The only place that rebuilds my children: lay the string out again, make one text element per line, size me to the block and put the block back at the anchor"

	textLayout := B5TextLayout of: string style: self textStyleObject maxWidth: maxWidth maxHeight: maxHeight.
	self removeChildren.
	textLayout lines do: [ :each | self addChild: (self elementFor: each) ].
	self extent: textLayout extent.
	self position: anchor
]

{ #category : 'accessing' }
B5Text >> text [
	"The string I show"

	^ string
]

{ #category : 'accessing' }
B5Text >> text: aString [
	"p5js text(str)"

	string := aString.
	self refreshText
]

{ #category : 'style' }
B5Text >> textAlign: aHorizontalSymbolOrAlign [
	"p5js textAlign(horizAlign): #left #center #right"

	self textStyleObject horizontalAlign: aHorizontalSymbolOrAlign.
	self refreshText
]

{ #category : 'style' }
B5Text >> textAlign: aHorizontalSymbolOrAlign vertical: aVerticalSymbolOrAlign [
	"p5js textAlign(horizAlign, vertAlign): #left #center #right and #top #center #bottom #baseline"

	self textStyleObject align: aHorizontalSymbolOrAlign vertical: aVerticalSymbolOrAlign.
	self refreshText
]

{ #category : 'metrics' }
B5Text >> textAscent [
	"p5js textAscent()"

	^ self textStyleObject font ascent
]

{ #category : 'metrics' }
B5Text >> textBounds [
	"p5js textBounds(): the rectangle of the text in the coordinates of my parent (read from the constraints and the layout, which are right before Bloc has laid me out)"

	^ self constraints position extent: textLayout extent
]

{ #category : 'metrics' }
B5Text >> textDescent [
	"p5js textDescent()"

	^ self textStyleObject font descent
]

{ #category : 'style' }
B5Text >> textFont [
	"p5js textFont(): the B5Font"

	^ self textStyleObject font
]

{ #category : 'style' }
B5Text >> textFont: aStringOrFont [
	"p5js textFont(font): a family name or a B5Font"

	self textStyleObject font: aStringOrFont.
	self refreshText
]

{ #category : 'accessing' }
B5Text >> textLayout [
	"The B5TextLayout that is on show (not layout, which is the Bloc layout of the element)"

	^ textLayout
]

{ #category : 'style' }
B5Text >> textLeading [
	"p5js textLeading()"

	^ self textStyleObject leading
]

{ #category : 'style' }
B5Text >> textLeading: aNumber [
	"p5js textLeading(n)"

	self textStyleObject leading: aNumber.
	self refreshText
]

{ #category : 'style' }
B5Text >> textSize [
	"p5js textSize()"

	^ self textStyleObject size
]

{ #category : 'style' }
B5Text >> textSize: aNumber [
	"p5js textSize(n). Also sets the leading, as p5js does"

	self textStyleObject size: aNumber.
	self refreshText
]

{ #category : 'style' }
B5Text >> textStyle: aSymbolOrEmphasis [
	"p5js textStyle(s): #normal #italic #bold #boldItalic"

	self textStyleObject emphasis: aSymbolOrEmphasis.
	self refreshText
]

{ #category : 'private' }
B5Text >> textStyleObject [
	"The B5TextStyle of my style"

	^ style textStyle
]

{ #category : 'metrics' }
B5Text >> textWidth [
	"The width of my block of text"

	^ textLayout width
]

{ #category : 'metrics' }
B5Text >> textWidth: aString [
	"p5js textWidth(str): how wide aString is in my font"

	^ self textStyleObject widthOf: aString
]

{ #category : 'style' }
B5Text >> textWrap: aSymbolOrWrap [
	"p5js textWrap(style): #word or #char. Only a text with a maxWidth wraps"

	self textStyleObject wrap: aSymbolOrWrap.
	self refreshText
]
