"
I am the abstract root of the Strategies that say where a block of text sits around its anchor point, a la p5js **textAlign()**.

Pattern: **Strategy** with a **Factory Method**. p5js has one function for two independent axes, so Bloc5 has two abstract subclasses, one per axis: B5HorizontalAlign (left, center, right) and B5VerticalAlign (top, center, bottom, baseline). Each concrete subclass is one p5 constant. B5TextAlign class>>named: finds the subclass of the axis it is sent to, answering to a symbol, so nothing lists the alignments.

Both axes answer the same question, anchorOffsetIn: a B5TextLayout, the distance from the anchor point to the top-left corner of the block, so the text does not test which alignment is selected.

Usage:
```
B5HorizontalAlign named: #center.
B5VerticalAlign center.
B5Text new textAlign: #right vertical: #bottom.
```
"
Class {
	#name : 'B5TextAlign',
	#superclass : 'Object',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5TextAlign class >> named: aSymbol [
	"Factory Method: answer the alignment of this axis whose alignName is aSymbol"

	^ (self subclasses detect: [ :each | each new alignName == aSymbol ] ifNone: [ self error: 'Unknown ' , self name , ' alignment: ' , aSymbol printString ]) new
]

{ #category : 'comparing' }
B5TextAlign >> = anObject [

	^ self class == anObject class
]

{ #category : 'accessing' }
B5TextAlign >> alignName [
	"The p5js-like name of this alignment as a symbol"

	^ self subclassResponsibility
]

{ #category : 'positioning' }
B5TextAlign >> anchorOffsetIn: aB5TextLayout [
	"The distance, along my axis, from the anchor point to the start of the block of aB5TextLayout"

	^ self subclassResponsibility
]

{ #category : 'comparing' }
B5TextAlign >> hash [

	^ self class hash
]
