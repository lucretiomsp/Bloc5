"
I am p5js beginShape(QUADS): every four vertices are one quadrilateral.
"
Class {
	#name : 'B5QuadsKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5QuadsKind class >> kindName [

	^ #quads
]

{ #category : 'grouping' }
B5QuadsKind >> groupsFrom: aCollectionOfPoints [

	^ self groupsOf: 4 from: aCollectionOfPoints
]

