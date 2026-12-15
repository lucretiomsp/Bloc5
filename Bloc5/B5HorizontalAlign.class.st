"
I am the abstract Strategy for the horizontal alignment of text, p5js textAlign(LEFT | CENTER | RIGHT).

Pattern: **Strategy** with a **Template Method**: lineOffsetOf:in: and anchorOffsetIn: both end in the one hook offsetOfWidth:in:, which each subclass redefines. The anchor offset is the offset of a line of no width, negated.

Usage:
```
B5HorizontalAlign right.
#center asB5HorizontalAlign.
```
"
Class {
	#name : 'B5HorizontalAlign',
	#superclass : 'B5TextAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5HorizontalAlign class >> center [
	"p5js textAlign(CENTER)"

	^ B5CenterAlign new
]

{ #category : 'instance creation' }
B5HorizontalAlign class >> left [
	"p5js textAlign(LEFT)"

	^ B5LeftAlign new
]

{ #category : 'instance creation' }
B5HorizontalAlign class >> right [
	"p5js textAlign(RIGHT)"

	^ B5RightAlign new
]

{ #category : 'positioning' }
B5HorizontalAlign >> anchorOffsetIn: aB5TextLayout [
	"p5js: a LEFT text starts at x, a CENTER text is centered on x and a RIGHT text ends at x"

	^ (self offsetOfWidth: 0 in: aB5TextLayout width) negated
]

{ #category : 'converting' }
B5HorizontalAlign >> asB5HorizontalAlign [
	"Double dispatch with Symbol>>asB5HorizontalAlign"

	^ self
]

{ #category : 'positioning' }
B5HorizontalAlign >> lineOffsetOf: aB5TextLine in: aB5TextLayout [
	"The x of aB5TextLine inside the block of aB5TextLayout"

	^ self offsetOfWidth: aB5TextLine width in: aB5TextLayout width
]

{ #category : 'positioning' }
B5HorizontalAlign >> offsetOfWidth: aLineWidth in: aBlockWidth [
	"Hook: the x of something aLineWidth wide inside a block aBlockWidth wide"

	^ self subclassResponsibility
]
