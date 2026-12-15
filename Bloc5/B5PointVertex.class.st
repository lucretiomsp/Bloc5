"
I am a plain vertex, p5js **vertex(x, y)**: one point of the path.
"
Class {
	#name : 'B5PointVertex',
	#superclass : 'B5Vertex',
	#instVars : [
		'point'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5PointVertex class >> point: aPoint [

	^ self new setPoint: aPoint
]

{ #category : 'comparing' }
B5PointVertex >> = anObject [

	^ self class == anObject class and: [ point = anObject point ]
]

{ #category : 'visiting' }
B5PointVertex >> acceptVisitor: aVisitor [

	^ aVisitor visitPointVertex: self
]

{ #category : 'comparing' }
B5PointVertex >> hash [

	^ point hash
]

{ #category : 'accessing' }
B5PointVertex >> point [

	^ point
]

{ #category : 'initialization' }
B5PointVertex >> setPoint: aPoint [

	point := aPoint asPoint
]
