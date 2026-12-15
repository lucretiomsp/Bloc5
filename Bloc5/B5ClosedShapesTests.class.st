"
Tests of the closed shapes of Phase 2: B5RoundedRect, B5RegularPolygon, B5Star, and of B5ShapeFactory.
"
Class {
	#name : 'B5ClosedShapesTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5ClosedShapesTests >> extentOf: aShape [
	"The extent given to the shape. Bloc answers 0@0 from extent until the first layout"

	^ aShape constraints horizontal resizer size @ aShape constraints vertical resizer size
]

{ #category : 'tests' }
B5ClosedShapesTests >> testFactoryCreatesTheKind [

	self assert: (B5ShapeFactory named: #star) class equals: B5Star.
	self assert: (B5ShapeFactory named: #regularPolygon) class equals: B5RegularPolygon.
	self assert: (B5ShapeFactory named: #circle) class equals: B5Circle
]

{ #category : 'tests' }
B5ClosedShapesTests >> testFactoryDoesNotCreateAbstractShapes [

	self deny: (B5ShapeFactory kinds includes: #openShape).
	self deny: (B5ShapeFactory kinds includes: #radialShape).
	self deny: (B5ShapeFactory kinds includes: #shape)
]

{ #category : 'tests' }
B5ClosedShapesTests >> testFactoryKindsHasPhase2Shapes [

	#( roundedRect regularPolygon star bezier spline ) do: [ :each |
		self assert: (B5ShapeFactory kinds includes: each) ]
]

{ #category : 'tests' }
B5ClosedShapesTests >> testFactoryUnknownKindFails [

	self should: [ B5ShapeFactory named: #nothing ] raise: Error
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRegularPolygonFirstVertexIsOnTop [
	| polygon |
	polygon := B5RegularPolygon sides: 4 radius: 10.
	self assert: ((polygon vertexAt: 1) - (10 @ 0)) r < 0.001.
	self assert: (self extentOf: polygon) equals: 20 @ 20
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRegularPolygonGeometryIsPolygon [

	self assert: B5RegularPolygon new geometry class equals: BlPolygonGeometry
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRegularPolygonNeedsThreeSides [

	self should: [ B5RegularPolygon new sides: 2 ] raise: Error
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRegularPolygonSidesAndRadius [
	| polygon |
	polygon := B5RegularPolygon sides: 5 radius: 40.
	self assert: polygon sides equals: 5.
	self assert: polygon vertices size equals: 5.
	polygon radius: 30.
	self assert: (self extentOf: polygon) equals: 60 @ 60.
	polygon vertices do: [ :each | self assert: ((each - (30 @ 30)) r closeTo: 30) ]
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRoundedRectDefaultsToRoundedGeometry [
	| rect |
	rect := B5RoundedRect new.
	self assert: rect geometry class equals: BlRoundedRectangleGeometry.
	self assert: (rect isKindOf: B5Rect)
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRoundedRectKeepsRectModes [
	| rect |
	rect := B5RoundedRect new cornerRadius: 12.
	rect mode: #corners; at: 50 @ 50 size: 250 @ 120.
	self assert: (self extentOf: rect) equals: 200 @ 70
]

{ #category : 'tests' }
B5ClosedShapesTests >> testRoundedRectOneRadiusPerCorner [
	| rect |
	rect := B5RoundedRect new topLeft: 0 topRight: 30 bottomRight: 5 bottomLeft: 10.
	self assert: rect cornerRadii topLeft equals: 0.
	self assert: rect cornerRadii topRight equals: 30.
	self assert: rect cornerRadii bottomRight equals: 5.
	self assert: rect cornerRadii bottomLeft equals: 10
]

{ #category : 'tests' }
B5ClosedShapesTests >> testStarAlternatesRadii [
	| star center |
	star := B5Star points: 5 outerRadius: 50 innerRadius: 20.
	center := 50 @ 50.
	self assert: star vertices size equals: 10.
	self assert: (((star vertexAt: 1) - center) r closeTo: 50).
	self assert: (((star vertexAt: 2) - center) r closeTo: 20)
]

{ #category : 'tests' }
B5ClosedShapesTests >> testStarSettersRebuildTheShape [
	| star |
	star := B5Star new.
	star points: 7.
	self assert: star vertices size equals: 14.
	star outerRadius: 80.
	self assert: (self extentOf: star) equals: 160 @ 160
]
