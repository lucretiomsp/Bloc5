"
Scale by a factor on each axis, p5js scale(x, y). Pattern: Command (concrete command of B5Transformation).

Usage: B5Scale factor: 2 @ 1
"
Class {
	#name : 'B5Scale',
	#superclass : 'B5Transformation',
	#instVars : [
		'factor'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5Scale class >> factor: aNumberOrPoint [

	^ self new setFactor: aNumberOrPoint asPoint
]

{ #category : 'comparing' }
B5Scale >> = anObject [

	^ self class == anObject class and: [ factor = anObject factor ]
]

{ #category : 'applying' }
B5Scale >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder scaleBy: factor
]

{ #category : 'accessing' }
B5Scale >> factor [

	^ factor
]

{ #category : 'comparing' }
B5Scale >> hash [

	^ factor hash
]

{ #category : 'initialization' }
B5Scale >> setFactor: aPoint [

	factor := aPoint
]
