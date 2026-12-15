"
I am the flat cap that extends by half of the stroke weight, p5js strokeCap(PROJECT). Bloc calls it a square cap. Pattern: Strategy (concrete strategy of B5StrokeCap).
"
Class {
	#name : 'B5ProjectCap',
	#superclass : 'B5StrokeCap',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5ProjectCap >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder capSquare
]

{ #category : 'accessing' }
B5ProjectCap >> capName [

	^ #project
]
