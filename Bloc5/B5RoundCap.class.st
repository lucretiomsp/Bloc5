"
I am the round cap, p5js strokeCap(ROUND). Pattern: Strategy (concrete strategy of B5StrokeCap).
"
Class {
	#name : 'B5RoundCap',
	#superclass : 'B5StrokeCap',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5RoundCap >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder capRound
]

{ #category : 'accessing' }
B5RoundCap >> capName [

	^ #round
]
