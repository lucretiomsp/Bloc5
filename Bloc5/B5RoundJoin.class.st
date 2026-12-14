"
I am the round join, p5js strokeJoin(ROUND). Pattern: Strategy (concrete strategy of B5StrokeJoin).
"
Class {
	#name : 'B5RoundJoin',
	#superclass : 'B5StrokeJoin',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5RoundJoin >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder joinRound
]

{ #category : 'accessing' }
B5RoundJoin >> joinName [

	^ #round
]
