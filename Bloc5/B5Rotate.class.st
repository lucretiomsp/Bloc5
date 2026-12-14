"
Rotate by an angle in degrees, p5js rotate(angle). Pattern: Command (concrete command of B5Transformation). The angle is in degrees whatever the B5AngleMode of the shape: the shape converts before creating me.

Usage: B5Rotate degrees: 15
"
Class {
	#name : 'B5Rotate',
	#superclass : 'B5Transformation',
	#instVars : [
		'degrees'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5Rotate class >> degrees: aNumber [

	^ self new setDegrees: aNumber
]

{ #category : 'comparing' }
B5Rotate >> = anObject [

	^ self class == anObject class and: [ degrees = anObject degrees ]
]

{ #category : 'applying' }
B5Rotate >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder rotateBy: degrees
]

{ #category : 'accessing' }
B5Rotate >> degrees [

	^ degrees
]

{ #category : 'comparing' }
B5Rotate >> hash [

	^ degrees hash
]

{ #category : 'initialization' }
B5Rotate >> setDegrees: aNumber [

	degrees := aNumber
]
