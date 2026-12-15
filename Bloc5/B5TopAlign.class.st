"
I am the top alignment, p5js textAlign(x, TOP): the anchor point is the top of the block. Pattern: Strategy (concrete strategy of B5VerticalAlign).
"
Class {
	#name : 'B5TopAlign',
	#superclass : 'B5VerticalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5TopAlign >> alignName [

	^ #top
]

{ #category : 'positioning' }
B5TopAlign >> anchorOffsetIn: aB5TextLayout [

	^ 0
]
