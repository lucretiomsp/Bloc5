"
I am p5js beginShape(QUAD_STRIP): the vertices come in pairs along the two sides of a strip, and each new pair makes a quadrilateral with the pair before it.
"
Class {
	#name : 'B5QuadStripKind',
	#superclass : 'B5PrimitiveKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5QuadStripKind class >> kindName [

	^ #quadStrip
]

{ #category : 'grouping' }
B5QuadStripKind >> groupsFrom: aCollectionOfPoints [

	^ (1 to: aCollectionOfPoints size - 3 by: 2) collect: [ :index |
		{ aCollectionOfPoints at: index. (aCollectionOfPoints at: index + 1). (aCollectionOfPoints at: index + 3). (aCollectionOfPoints at: index + 2) } ]
]

