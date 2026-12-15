"
I am the abstract superclass of closed shapes whose vertices lie around a center: B5RegularPolygon and B5Star.

Pattern: **Template Method**. refreshGeometry fixes the steps (vertices on a circle, from the top, clockwise; extent; polygon geometry). My subclasses only answer vertexCount, radiusAt: (the distance of a vertex to the center) and outerRadius (the radius of the box).

The shape box is 2 * outerRadius wide and tall, and the center of the shape is the center of the box.
"
Class {
	#name : 'B5RadialShape',
	#superclass : 'B5Shape',
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'testing' }
B5RadialShape class >> isAbstractShape [

	^ self == B5RadialShape
]

{ #category : 'initialization' }
B5RadialShape >> initialize [

	super initialize.
	self refreshGeometry.
	self
		background: Color black;
		position: B5Space centerCoordinates
]

{ #category : 'geometry' }
B5RadialShape >> outerRadius [
	"The largest distance of a vertex to the center"

	^ self subclassResponsibility
]

{ #category : 'geometry' }
B5RadialShape >> radiusAt: anIndex [
	"The distance to the center of the vertex number anIndex"

	^ self subclassResponsibility
]

{ #category : 'geometry' }
B5RadialShape >> refreshGeometry [

	self
		extent: (self outerRadius * 2) asPoint;
		geometry: (BlPolygonGeometry vertices: self vertices)
]

{ #category : 'geometry' }
B5RadialShape >> vertexAt: anIndex [
	"The vertex number anIndex (1 to vertexCount), in the box of the shape. The first one is at the top"

	| angle radius center |
	angle := (Float pi * 2 * (anIndex - 1) / self vertexCount) - (Float pi / 2).
	radius := self radiusAt: anIndex.
	center := self outerRadius asPoint.
	^ center + ((radius * angle cos) @ (radius * angle sin))
]

{ #category : 'geometry' }
B5RadialShape >> vertexCount [

	^ self subclassResponsibility
]

{ #category : 'geometry' }
B5RadialShape >> vertices [

	^ (1 to: self vertexCount) collect: [ :each | self vertexAt: each ]
]
