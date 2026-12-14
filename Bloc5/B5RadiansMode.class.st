"
Angles are in radians (p5js RADIANS). Pattern: Strategy (concrete strategy of B5AngleMode).
"
Class {
	#name : 'B5RadiansMode',
	#superclass : 'B5AngleMode',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'converting' }
B5RadiansMode >> fromDegrees: aNumber [

	^ aNumber degreesToRadians
]

{ #category : 'converting' }
B5RadiansMode >> toDegrees: aNumber [

	^ aNumber radiansToDegrees
]
