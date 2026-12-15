"
I am the center alignment, p5js textAlign(CENTER). Pattern: Strategy (concrete strategy of B5HorizontalAlign).
"
Class {
	#name : 'B5CenterAlign',
	#superclass : 'B5HorizontalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5CenterAlign >> alignName [

	^ #center
]

{ #category : 'positioning' }
B5CenterAlign >> offsetOfWidth: aLineWidth in: aBlockWidth [

	^ (aBlockWidth - aLineWidth) / 2
]
