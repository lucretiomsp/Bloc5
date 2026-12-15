"
I am the vertical center alignment, p5js textAlign(x, CENTER): the anchor point is the middle of the block. Pattern: Strategy (concrete strategy of B5VerticalAlign).
"
Class {
	#name : 'B5MiddleAlign',
	#superclass : 'B5VerticalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5MiddleAlign >> alignName [

	^ #center
]

{ #category : 'positioning' }
B5MiddleAlign >> anchorOffsetIn: aB5TextLayout [

	^ (aB5TextLayout height / 2) negated
]
