"
I am the result of laying a string out with a B5TextStyle: the lines (B5TextLine), where each one starts, how big the block is and where the block is from its anchor point.

Pattern: **Value object built by a Facade over Strategies**. I am computed once, when I am created, and I never change: when the string or the style changes, B5Text asks for a new layout. I ask the wrap Strategy for the lines and the two align Strategies for the offsets, so I test none of them.

p5js mapping: text(str, x, y, maxWidth, maxHeight). maxWidth makes the lines wrap and the block as wide as the box. maxHeight keeps only the lines that fit in the box (at least one). A text with no box has infinity for both.

Usage:
```
B5TextLayout of: 'one two three' style: B5TextStyle new maxWidth: 80 maxHeight: Float infinity.
```
"
Class {
	#name : 'B5TextLayout',
	#superclass : 'Object',
	#instVars : [
		'style',
		'lines',
		'width',
		'height'
	],
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5TextLayout class >> of: aString style: aB5TextStyle maxWidth: aWidth maxHeight: aHeight [
	"Lay aString out with aB5TextStyle in a box aWidth by aHeight (infinity for no box)"

	^ self new setString: aString style: aB5TextStyle maxWidth: aWidth maxHeight: aHeight
]

{ #category : 'accessing' }
B5TextLayout >> anchorOffset [
	"From the anchor point of the text (p5js x and y) to the top left of the block: what the two alignments ask for"

	^ (style horizontalAlign anchorOffsetIn: self) @ (style verticalAlign anchorOffsetIn: self)
]

{ #category : 'accessing' }
B5TextLayout >> extent [

	^ width @ height
]

{ #category : 'accessing' }
B5TextLayout >> font [

	^ style font
]

{ #category : 'accessing' }
B5TextLayout >> height [

	^ height
]

{ #category : 'accessing' }
B5TextLayout >> leading [

	^ style leading
]

{ #category : 'accessing' }
B5TextLayout >> lines [
	"The B5TextLine that are drawn, from top to bottom"

	^ lines
]

{ #category : 'private' }
B5TextLayout >> measuredLinesOf: aString maxWidth: aWidth [

	^ (style wrap linesOf: aString font: style font maxWidth: aWidth) collect: [ :each |
		  B5TextLine string: each width: (style widthOf: each) ]
]

{ #category : 'initialization' }
B5TextLayout >> setString: aString style: aB5TextStyle maxWidth: aWidth maxHeight: aHeight [

	| measured fitting |
	style := aB5TextStyle.
	measured := self measuredLinesOf: aString maxWidth: aWidth.
	fitting := ((aHeight / style leading) min: measured size) floor max: 1.
	measured := measured first: fitting.
	width := aWidth isInfinite
		         ifTrue: [ (measured collect: #width) max ]
		         ifFalse: [ aWidth ].
	height := measured size * style leading.
	lines := measured withIndexCollect: [ :each :index |
		         each at: (style horizontalAlign lineOffsetOf: each in: self) @ ((index - 1) * style leading) ]
]

{ #category : 'accessing' }
B5TextLayout >> width [

	^ width
]
