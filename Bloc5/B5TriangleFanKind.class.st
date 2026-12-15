"
I am p5js beginShape(TRIANGLE_FAN): the first vertex is the center, and it makes a triangle with every two consecutive other vertices.
"
Class {
	#name : 'B5TriangleFanKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5TriangleFanKind class >> kindName [

	^ #triangleFan
]

{ #category : 'grouping' }
B5TriangleFanKind >> groupsFrom: aCollectionOfPoints [

	^ (2 to: aCollectionOfPoints size - 1) collect: [ :index |
		{ aCollectionOfPoints first. (aCollectionOfPoints at: index). (aCollectionOfPoints at: index + 1) } ]
]

