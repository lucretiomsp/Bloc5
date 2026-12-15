"
I am p5js beginShape(LINES): every two vertices are one separate line.
"
Class {
	#name : 'B5LinesKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5LinesKind class >> kindName [

	^ #lines
]

{ #category : 'grouping' }
B5LinesKind >> groupsFrom: aCollectionOfPoints [

	^ self groupsOf: 2 from: aCollectionOfPoints
]

{ #category : 'building' }
B5LinesKind >> subpathOf: aCollectionOfPoints [

	^ B5Subpath open: aCollectionOfPoints
]
