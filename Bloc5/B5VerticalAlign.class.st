"
I am the abstract Strategy for the vertical alignment of text, p5js textAlign(horizAlign, TOP | CENTER | BOTTOM | BASELINE).

Pattern: **Strategy** (concrete strategies B5TopAlign, B5MiddleAlign, B5BottomAlign, B5BaselineAlign). I only answer anchorOffsetIn:, the distance from the anchor point up to the top of the block.

Usage:
```
B5VerticalAlign bottom.
#baseline asB5VerticalAlign.
```
"
Class {
	#name : 'B5VerticalAlign',
	#superclass : 'B5TextAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5VerticalAlign class >> baseline [
	"p5js textAlign(x, BASELINE)"

	^ B5BaselineAlign new
]

{ #category : 'instance creation' }
B5VerticalAlign class >> bottom [
	"p5js textAlign(x, BOTTOM)"

	^ B5BottomAlign new
]

{ #category : 'instance creation' }
B5VerticalAlign class >> center [
	"p5js textAlign(x, CENTER)"

	^ B5MiddleAlign new
]

{ #category : 'instance creation' }
B5VerticalAlign class >> top [
	"p5js textAlign(x, TOP)"

	^ B5TopAlign new
]

{ #category : 'converting' }
B5VerticalAlign >> asB5VerticalAlign [
	"Double dispatch with Symbol>>asB5VerticalAlign"

	^ self
]
