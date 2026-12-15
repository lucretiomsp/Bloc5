"
I am p5js beginShape(TRIANGLE_STRIP): every vertex makes a triangle with the two vertices before it.
"
Class {
	#name : 'B5TriangleStripKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5TriangleStripKind class >> kindName [

	^ #triangleStrip
]

{ #category : 'grouping' }
B5TriangleStripKind >> groupsFrom: aCollectionOfPoints [

	^ (1 to: aCollectionOfPoints size - 2) collect: [ :index | aCollectionOfPoints copyFrom: index to: index + 2 ]
]

