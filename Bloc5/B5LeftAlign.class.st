"
I am the left alignment, p5js textAlign(LEFT). Pattern: Strategy (concrete strategy of B5HorizontalAlign).
"
Class {
	#name : 'B5LeftAlign',
	#superclass : 'B5HorizontalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5LeftAlign >> alignName [

	^ #left
]

{ #category : 'positioning' }
B5LeftAlign >> offsetOfWidth: aLineWidth in: aBlockWidth [

	^ 0
]
