"
I am the flat cap that stops at the end point, p5js strokeCap(SQUARE). Bloc calls it a butt cap. Pattern: Strategy (concrete strategy of B5StrokeCap). I am the default cap of open shapes.
"
Class {
	#name : 'B5SquareCap',
	#superclass : 'B5StrokeCap',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'applying' }
B5SquareCap >> applyTo: aBlBorderBuilder [

	aBlBorderBuilder capButt
]

{ #category : 'accessing' }
B5SquareCap >> capName [

	^ #square
]
