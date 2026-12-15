"
I am the bottom alignment, p5js textAlign(x, BOTTOM): the anchor point is the bottom of the block. Pattern: Strategy (concrete strategy of B5VerticalAlign).
"
Class {
	#name : 'B5BottomAlign',
	#superclass : 'B5VerticalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5BottomAlign >> alignName [

	^ #bottom
]

{ #category : 'positioning' }
B5BottomAlign >> anchorOffsetIn: aB5TextLayout [

	^ aB5TextLayout height negated
]
