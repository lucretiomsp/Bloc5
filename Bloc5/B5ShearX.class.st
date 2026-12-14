"
Shear along x by an angle in degrees, p5js shearX(angle). Pattern: Command (concrete command of B5Transformation). The angle is in degrees whatever the B5AngleMode of the shape: the shape converts before creating me.

Usage: B5ShearX degrees: 15
"
Class {
	#name : 'B5ShearX',
	#superclass : 'B5Transformation',
	#instVars : [
		'degrees'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5ShearX class >> degrees: aNumber [

	^ self new setDegrees: aNumber
]

{ #category : 'comparing' }
B5ShearX >> = anObject [

	^ self class == anObject class and: [ degrees = anObject degrees ]
]

{ #category : 'applying' }
B5ShearX >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder skewX: degrees
]

{ #category : 'accessing' }
B5ShearX >> degrees [

	^ degrees
]

{ #category : 'comparing' }
B5ShearX >> hash [

	^ degrees hash
]

{ #category : 'initialization' }
B5ShearX >> setDegrees: aNumber [

	degrees := aNumber
]
