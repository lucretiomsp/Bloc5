"
I am the abstract superclass of the kinds that cut the vertices into groups: points, lines, triangles, triangle fan and strip, quads, quad strip.

Pattern: **Template Method**. subpathsFrom:ending: fixes the steps (take the points of the shape, cut them with groupsFrom:, make one subpath of each with subpathOf:). My subclasses answer groupsFrom: and, when a group is not a closed polygon, subpathOf:. The ending of endShape does not change the groups: a triangle is always closed.
"
Class {
	#name : 'B5PrimitiveKind',
	#superclass : 'B5ShapeKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'testing' }
B5PrimitiveKind class >> isAbstractKind [

	^ self == B5PrimitiveKind or: [ super isAbstractKind ]
]

{ #category : 'grouping' }
B5PrimitiveKind >> groupsFrom: aCollectionOfPoints [
	"The groups of points, each one the points of a subpath"

	^ self subclassResponsibility
]

{ #category : 'grouping' }
B5PrimitiveKind >> groupsOf: aNumber from: aCollectionOfPoints [
	"The complete consecutive groups of aNumber points; leftover points are ignored, as p5js does"

	^ (1 to: aCollectionOfPoints size - aNumber + 1 by: aNumber) collect: [ :start |
		  aCollectionOfPoints copyFrom: start to: start + aNumber - 1 ]
]

{ #category : 'building' }
B5PrimitiveKind >> subpathOf: aCollectionOfPoints [
	"A group is a closed polygon unless a subclass says otherwise"

	^ B5Subpath closed: aCollectionOfPoints
]

{ #category : 'building' }
B5PrimitiveKind >> subpathsFrom: aCollectionOfContours ending: aShapeEnding [

	aCollectionOfContours ifEmpty: [ ^ #(  ) ].
	^ (self groupsFrom: aCollectionOfContours first) collect: [ :each | self subpathOf: each ]
]
