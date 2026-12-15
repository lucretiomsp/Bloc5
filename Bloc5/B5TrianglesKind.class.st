"
I am p5js beginShape(TRIANGLES): every three vertices are one triangle.
"
Class {
	#name : 'B5TrianglesKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5TrianglesKind class >> kindName [

	^ #triangles
]

{ #category : 'grouping' }
B5TrianglesKind >> groupsFrom: aCollectionOfPoints [

	^ self groupsOf: 3 from: aCollectionOfPoints
]

