"
I am p5js beginShape(POINTS): every vertex is a dot. A dot is a segment of length 0 and only a round cap draws it, so configure: gives the shape a round cap.
"
Class {
	#name : 'B5PointsKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5PointsKind class >> kindName [

	^ #points
]

{ #category : 'grouping' }
B5PointsKind >> groupsFrom: aCollectionOfPoints [

	^ aCollectionOfPoints collect: [ :each | { each } ]
]

{ #category : 'applying' }
B5PointsKind >> configure: aCustomShape [

	aCustomShape strokeCap: #round
]

{ #category : 'building' }
B5PointsKind >> subpathOf: aCollectionOfPoints [

	^ B5Subpath open: aCollectionOfPoints
]
