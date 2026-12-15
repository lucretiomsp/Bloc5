"
I am the right alignment, p5js textAlign(RIGHT). Pattern: Strategy (concrete strategy of B5HorizontalAlign).
"
Class {
	#name : 'B5RightAlign',
	#superclass : 'B5HorizontalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5RightAlign >> alignName [

	^ #right
]

{ #category : 'positioning' }
B5RightAlign >> offsetOfWidth: aLineWidth in: aBlockWidth [

	^ aBlockWidth - aLineWidth
]
