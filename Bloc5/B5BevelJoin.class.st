"
I am the bevel join, p5js strokeJoin(BEVEL). Pattern: Strategy (concrete strategy of B5StrokeJoin).
"
Class {
	#name : 'B5BevelJoin',
	#superclass : 'B5StrokeJoin',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5BevelJoin >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder joinBevel
]

{ #category : 'accessing' }
B5BevelJoin >> joinName [

	^ #bevel
]
