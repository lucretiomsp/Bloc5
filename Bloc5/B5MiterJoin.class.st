"
I am the miter join, p5js strokeJoin(MITER). Pattern: Strategy (concrete strategy of B5StrokeJoin).
"
Class {
	#name : 'B5MiterJoin',
	#superclass : 'B5StrokeJoin',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5MiterJoin >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder joinMiter
]

{ #category : 'accessing' }
B5MiterJoin >> joinName [

	^ #miter
]
