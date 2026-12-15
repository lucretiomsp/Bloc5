"
I am the Bloc geometry of a B5CustomShape: a list of B5Subpath drawn as one path. Bloc has no geometry for several separate pieces of path, so I add the missing one (a subclass of BlElementVectorGeometry, like BlPolygonGeometry).

The subpaths are one Cairo path, so a fill uses the non-zero winding rule: a subpath that goes the opposite way round to the one around it is a hole (B5PathKind reverses the contours for that).

I have caps and joins, as an open path can be stroked.
"
Class {
	#name : 'B5PathGeometry',
	#superclass : 'BlElementVectorGeometry',
	#instVars : [
		'subpaths'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5PathGeometry class >> subpaths: aCollectionOfSubpaths [

	^ self new subpaths: aCollectionOfSubpaths; yourself
]

{ #category : 'comparing' }
B5PathGeometry >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	^ subpaths = anObject subpaths
]

{ #category : 'geometry' }
B5PathGeometry >> aeApplyTo: aeCanvas element: aBlElement [

	aeCanvas pathFactory: [ :cairoContext | subpaths do: [ :each | each drawOn: cairoContext ] ]
]

{ #category : 'geometry' }
B5PathGeometry >> allPoints [

	^ subpaths flatCollect: #points
]

{ #category : 'geometry' }
B5PathGeometry >> containsPoint: aPoint alreadyInGeometryBoundsOf: aBlElement [

	| distance |
	distance := aBlElement border width / 2.
	^ subpaths anySatisfy: [ :each | each containsPoint: aPoint within: distance ]
]

{ #category : 'geometry' }
B5PathGeometry >> geometryBounds: aBlBounds [

	| points |
	points := self allPoints.
	points ifEmpty: [ ^ aBlBounds origin: 0 @ 0 extent: 0 @ 0 ].
	^ aBlBounds rectangle: (Rectangle encompassing: points)
]

{ #category : 'testing' }
B5PathGeometry >> hasCaps [

	^ true
]

{ #category : 'testing' }
B5PathGeometry >> hasJoins [

	^ true
]

{ #category : 'comparing' }
B5PathGeometry >> hash [

	^ subpaths hash
]

{ #category : 'initialization' }
B5PathGeometry >> initialize [

	super initialize.
	subpaths := #(  )
]

{ #category : 'geometry' }
B5PathGeometry >> matchExtent: aPoint [

	extent := aPoint
]

{ #category : 'accessing' }
B5PathGeometry >> subpaths [

	^ subpaths
]

{ #category : 'accessing' }
B5PathGeometry >> subpaths: aCollectionOfSubpaths [

	subpaths := aCollectionOfSubpaths asArray.
	extent := (self geometryBounds: BlBounds new) corner.
	self releaseCache
]
