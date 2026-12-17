"
I am a font a la p5js **p5.Font**: a family, a size and a B5FontEmphasis. I also know how wide a string is in me.

Pattern: **Value object**. I am immutable: withSize:, withFamily: and withEmphasis: answer a new font, so a B5TextStyle can share me. I remember the widths I have already measured (memoization), because measuring goes through Bloc and wrapping a paragraph asks for many widths. Two fonts with the same family, size and emphasis are equal.

p5js mapping:
- textFont(name) -> B5Font family: name (or just the name, see String>>asB5Font)
- textSize(n) -> withSize:
- textStyle(s) -> withEmphasis:
- textWidth(str) -> widthOf:
- textAscent(), textDescent() -> ascent, descent
- loadFont(path) -> B5Font loadFrom: path (see B5FontLoader and docs/phases/phase-05-fonts.md)

Defaults: Helvetica, size 16, normal emphasis (the defaults B5Text always had).

Usage:
```
| font |
font := B5Font family: 'Helvetica' size: 24.
font widthOf: 'Hello'.
(font withEmphasis: #bold) ascent.
```
"
Class {
	#name : 'B5Font',
	#superclass : 'Object',
	#instVars : [
		'family',
		'size',
		'emphasis',
		'widths',
		'metrics'
	],
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5Font class >> family: aString [
	"A regular font of the family aString, in the default size"

	^ self new setFamily: aString
]

{ #category : 'instance creation' }
B5Font class >> family: aString size: aNumber [
	"p5js textFont(name) followed by textSize(n)"

	^ self new
		  setFamily: aString;
		  setSize: aNumber;
		  yourself
]

{ #category : 'instance creation' }
B5Font class >> family: aString size: aNumber emphasis: aSymbolOrEmphasis [
	"p5js textFont(name), textSize(n) and textStyle(s) together"

	^ self new
		  setFamily: aString;
		  setSize: aNumber;
		  setEmphasis: aSymbolOrEmphasis asB5FontEmphasis;
		  yourself
]

{ #category : 'instance creation' }
B5Font class >> loadFrom: aPathOrFileReference [
	"p5js loadFont(path): load the TTF, OTF or TTC file and answer a regular font of its family, in the default size. See B5FontLoader"

	^ B5FontLoader new load: aPathOrFileReference
]

{ #category : 'comparing' }
B5Font >> = anObject [

	^ self class == anObject class and: [
		  family = anObject family and: [
			  size = anObject size and: [ emphasis = anObject emphasis ] ] ]
]

{ #category : 'applying' }
B5Font >> applyTo: aBlText [
	"Configure the Bloc text with my family, size and emphasis. Answer the text"

	aBlText
		fontName: family;
		fontSize: size.
	emphasis applyTo: aBlText.
	^ aBlText
]

{ #category : 'converting' }
B5Font >> asB5Font [
	"Double dispatch with String>>asB5Font, so textFont: accepts both a name and a font without type tests"

	^ self
]

{ #category : 'converting' }
B5Font >> asB5FontIn: aB5Font [
	"Double dispatch with String>>asB5FontIn: a font replaces the current one as it is"

	^ self
]

{ #category : 'metrics' }
B5Font >> ascent [
	"p5js textAscent(): the height of the glyphs above the baseline"

	^ self metrics x
]

{ #category : 'metrics' }
B5Font >> descent [
	"p5js textDescent(): the height of the glyphs below the baseline"

	^ self metrics y
]

{ #category : 'accessing' }
B5Font >> emphasis [
	"p5js textStyle(): a B5FontEmphasis"

	^ emphasis
]

{ #category : 'accessing' }
B5Font >> family [
	"p5js textFont(): the name of the family"

	^ family
]

{ #category : 'comparing' }
B5Font >> hash [

	^ (family hash bitXor: size hash) bitXor: emphasis hash
]

{ #category : 'initialization' }
B5Font >> initialize [

	super initialize.
	family := 'Helvetica'.
	size := 16.
	emphasis := B5FontEmphasis normal.
	widths := Dictionary new
]

{ #category : 'metrics' }
B5Font >> lineHeight [
	"The height of a line of glyphs: ascent plus descent. Not the leading, which is a text style choice"

	^ self ascent + self descent
]

{ #category : 'private' }
B5Font >> measuredElementFor: aString [
	"A Bloc text element showing aString in me, measured by its font metrics (not by the ink of the glyphs), so every string of the font has the same height and baseline"

	| element |
	element := BlTextElement new text: (self applyTo: aString asRopedText).
	element labelMeasurement.
	element forceLayout.
	^ element
]

{ #category : 'private' }
B5Font >> metrics [
	"ascent @ descent, measured once"

	^ metrics ifNil: [
		  | element |
		  element := self measuredElementFor: 'Hg'.
		  metrics := element baselineOffset @ (element extent y - element baselineOffset) ]
]

{ #category : 'printing' }
B5Font >> printOn: aStream [

	aStream
		nextPutAll: 'B5Font(';
		nextPutAll: family;
		space;
		print: size;
		space;
		nextPutAll: emphasis emphasisName;
		nextPut: $)
]

{ #category : 'initialization' }
B5Font >> setEmphasis: aB5FontEmphasis [

	emphasis := aB5FontEmphasis
]

{ #category : 'initialization' }
B5Font >> setFamily: aString [

	family := aString
]

{ #category : 'initialization' }
B5Font >> setSize: aNumber [

	size := aNumber
]

{ #category : 'accessing' }
B5Font >> size [
	"p5js textSize()"

	^ size
]

{ #category : 'metrics' }
B5Font >> widthOf: aString [
	"p5js textWidth(str): the advance width of aString in me, including its spaces"

	^ widths at: aString ifAbsentPut: [ (self measuredElementFor: aString) paragraph advance ]
]

{ #category : 'copying' }
B5Font >> withEmphasis: aSymbolOrEmphasis [
	"p5js textStyle(s): a font like me with another emphasis"

	^ self class family: family size: size emphasis: aSymbolOrEmphasis
]

{ #category : 'copying' }
B5Font >> withFamily: aString [
	"p5js textFont(name): a font like me with another family"

	^ self class family: aString size: size emphasis: emphasis
]

{ #category : 'copying' }
B5Font >> withSize: aNumber [
	"p5js textSize(n): a font like me with another size"

	^ self class family: family size: aNumber emphasis: emphasis
]
