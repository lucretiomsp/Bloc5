"
Shift by an offset, p5js translate(x, y). Pattern: Command (concrete command of B5Transformation).

Usage: B5Translate offset: 100 @ 50
"
Class {
	#name : 'B5Translate',
	#superclass : 'B5Transformation',
	#instVars : [
		'offset'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5Translate class >> offset: aPoint [

	^ self new setOffset: aPoint
]

{ #category : 'comparing' }
B5Translate >> = anObject [

	^ self class == anObject class and: [ offset = anObject offset ]
]

{ #category : 'applying' }
B5Translate >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder translateBy: offset
]

{ #category : 'comparing' }
B5Translate >> hash [

	^ offset hash
]

{ #category : 'accessing' }
B5Translate >> offset [

	^ offset
]

{ #category : 'initialization' }
B5Translate >> setOffset: aPoint [

	offset := aPoint
]
