"
Shear along y by an angle in degrees, p5js shearY(angle). Pattern: Command (concrete command of B5Transformation). The angle is in degrees whatever the B5AngleMode of the shape: the shape converts before creating me.

Usage: B5ShearY degrees: 15
"
Class {
	#name : 'B5ShearY',
	#superclass : 'B5Transformation',
	#instVars : [
		'degrees'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5ShearY class >> degrees: aNumber [

	^ self new setDegrees: aNumber
]

{ #category : 'comparing' }
B5ShearY >> = anObject [

	^ self class == anObject class and: [ degrees = anObject degrees ]
]

{ #category : 'applying' }
B5ShearY >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder skewY: degrees
]

{ #category : 'accessing' }
B5ShearY >> degrees [

	^ degrees
]

{ #category : 'comparing' }
B5ShearY >> hash [

	^ degrees hash
]

{ #category : 'initialization' }
B5ShearY >> setDegrees: aNumber [

	degrees := aNumber
]
