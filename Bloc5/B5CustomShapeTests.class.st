"
Tests of the custom shapes of Phase 3: B5ShapeBuilder, the vertices and their visitor B5PathSampler, the shape kinds and endings, B5Subpath, B5PathGeometry and B5CustomShape.
"
Class {
	#name : 'B5CustomShapeTests',
	#superclass : 'TestCase',
	#instVars : [
		'builder'
	],
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'running' }
B5CustomShapeTests >> setUp [

	super setUp.
	builder := B5ShapeBuilder new
]

{ #category : 'helpers' }
B5CustomShapeTests >> shapeOfKind: aSymbol vertices: aCollectionOfPoints [

	builder beginShape: aSymbol.
	aCollectionOfPoints do: [ :each | builder vertex: each ].
	^ builder endShape
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testBezierVertexNeedsAPreviousVertex [

	builder beginShape.
	builder bezierVertex: 0 @ 0 control2: 1 @ 1 anchor: 2 @ 2.
	self should: [ builder endShape ] raise: Error
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testBezierVertexSamplesTheCurve [
	| shape points |
	builder curveDetail: 4.
	builder beginShape.
	builder vertex: 0 @ 0.
	builder bezierVertex: 0 @ 100 control2: 100 @ 100 anchor: 100 @ 0.
	shape := builder endShape.
	points := shape subpaths first points.
	self assert: points size equals: 5.
	self assert: points first equals: 0 @ 0.
	self assert: points third equals: 50 @ 75.
	self assert: points last equals: 100 @ 0
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testBuilderCanBuildASecondShape [

	builder beginShape.
	builder vertex: 0 @ 0.
	builder endShape.
	self deny: builder isBuilding.
	builder beginShape.
	builder vertex: 5 @ 5.
	self assert: builder endShape subpaths first points equals: { 5 @ 5 }
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testBuilderErrorsOutOfOrder [

	self should: [ builder vertex: 1 @ 1 ] raise: Error.
	self should: [ builder endShape ] raise: Error.
	self should: [ builder beginContour ] raise: Error.
	builder beginShape.
	self should: [ builder beginShape ] raise: Error.
	self should: [ builder endContour ] raise: Error
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testClosedEndShapeClosesThePath [
	| shape |
	builder beginShape.
	builder vertex: 0 @ 0; vertex: 10 @ 0; vertex: 10 @ 10.
	shape := builder endShape: #close.
	self assert: shape subpaths size equals: 1.
	self assert: shape subpaths first isClosed
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testContourIsAHoleGoingTheOtherWay [
	| shape outline hole |
	builder beginShape.
	builder vertex: 0 @ 0; vertex: 100 @ 0; vertex: 100 @ 100; vertex: 0 @ 100.
	builder beginContour.
	builder vertex: 25 @ 25; vertex: 75 @ 25; vertex: 75 @ 75; vertex: 25 @ 75.
	builder endContour.
	shape := builder endShape: #close.
	self assert: shape subpaths size equals: 2.
	outline := shape subpaths first.
	hole := shape subpaths second.
	self assert: hole isClosed.
	self assert: hole signedArea * outline signedArea < 0
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testContourNotAllowedInTriangles [

	builder beginShape: #triangles.
	self should: [ builder beginContour ] raise: Error
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testContourRendersAsAHole [
	| shape host form |
	builder beginShape.
	builder vertex: 20 @ 20; vertex: 180 @ 20; vertex: 180 @ 180; vertex: 20 @ 180.
	builder beginContour.
	builder vertex: 60 @ 60; vertex: 140 @ 60; vertex: 140 @ 140; vertex: 60 @ 140.
	builder endContour.
	shape := builder endShape: #close.
	shape fill: Color orange.
	host := BlElement new
		        extent: 200 @ 200;
		        background: Color white;
		        addChild: shape;
		        yourself.
	form := host exportAsForm.
	self assert: (form pixelValueAt: 30 @ 30) equals: (Color orange pixelValueForDepth: 32).
	self assert: (form pixelValueAt: 100 @ 100) equals: (Color white pixelValueForDepth: 32)
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testCurvesNotAllowedInTriangles [

	builder beginShape: #triangles.
	self should: [ builder splineVertex: 1 @ 1 ] raise: Error.
	self should: [ builder bezierVertex: 1 @ 1 control2: 2 @ 2 anchor: 3 @ 3 ] raise: Error
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testCustomShapeDefaults [
	| shape |
	shape := B5CustomShape new.
	self assert: shape subpaths isEmpty.
	self assert: shape geometry class equals: B5PathGeometry.
	self assert: shape capStyle equals: B5StrokeCap square.
	self assert: shape outskirts equals: BlOutskirts centered
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testCustomShapeExtentHoldsItsPoints [
	| shape |
	shape := self shapeOfKind: #path vertices: { 10 @ 20. 110 @ 20. 60 @ 90 }.
	self assert: shape geometry geometryBounds corner equals: 110 @ 90.
	self assert: shape constraints horizontal resizer size equals: 110.
	self assert: shape constraints vertical resizer size equals: 90
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testCustomShapeIsInTheFactory [

	self assert: (B5ShapeFactory named: #customShape) class equals: B5CustomShape.
	self assert: (B5ShapeFactory kinds includes: #customShape)
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testCustomShapeStyleApplies [
	| shape |
	shape := self shapeOfKind: #path vertices: { 0 @ 0. 10 @ 10 }.
	shape stroke: Color red; strokeWeight: 5; strokeCap: #round.
	self assert: shape border width equals: 5.
	self assert: shape capStyle equals: B5StrokeCap round
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testDefaultShapeIsOpenPath [
	| shape |
	builder beginShape.
	builder vertex: 0 @ 0; vertex: 10 @ 0; vertex: 10 @ 10.
	shape := builder endShape.
	self assert: shape subpaths size equals: 1.
	self deny: shape subpaths first isClosed.
	self assert: shape subpaths first points equals: { 0 @ 0. 10 @ 0. 10 @ 10 }
]

{ #category : 'tests - parts' }
B5CustomShapeTests >> testEndingsAreStrategies [
	| open |
	open := B5Subpath open: { 0 @ 0. 1 @ 0. 1 @ 1 }.
	self assert: (#open asB5ShapeEnding finish: open) equals: open.
	self assert: (#close asB5ShapeEnding finish: open) isClosed.
	self assert: B5ShapeEnding close asB5ShapeEnding equals: B5CloseEnding new
]

{ #category : 'tests - shape' }
B5CustomShapeTests >> testGeometryContainsPoint [
	| shape geometry |
	shape := self shapeOfKind: #triangles vertices: { 0 @ 0. 100 @ 0. 0 @ 100 }.
	geometry := shape geometry.
	self assert: (geometry containsPoint: 10 @ 10 alreadyInGeometryBoundsOf: shape).
	self deny: (geometry containsPoint: 90 @ 90 alreadyInGeometryBoundsOf: shape)
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testKindFactoryAnswersEveryP5Kind [

	self
		assert: B5ShapeKind kindNames
		equals: #( lines path points quadStrip quads triangleFan triangleStrip triangles ).
	self assert: #triangleFan asB5ShapeKind class equals: B5TriangleFanKind.
	self should: [ #nothing asB5ShapeKind ] raise: Error
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testLinesAreSeparateOpenSegments [
	| shape |
	shape := self shapeOfKind: #lines vertices: { 0 @ 0. 10 @ 0. 20 @ 0. 30 @ 0. 99 @ 99 }.
	self assert: shape subpaths size equals: 2.
	self deny: shape subpaths first isClosed.
	self assert: shape subpaths second points equals: { 20 @ 0. 30 @ 0 }
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testPointsAreDotsWithARoundCap [
	| shape |
	shape := self shapeOfKind: #points vertices: { 1 @ 1. 5 @ 5 }.
	self assert: shape subpaths size equals: 2.
	self assert: shape subpaths first points equals: { 1 @ 1 }.
	self assert: shape capStyle equals: B5StrokeCap round
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testQuadStripPairsMakeQuads [
	| shape |
	shape := self shapeOfKind: #quadStrip vertices: { 0 @ 0. 0 @ 10. 10 @ 0. 10 @ 10. 20 @ 0. 20 @ 10 }.
	self assert: shape subpaths size equals: 2.
	self assert: shape subpaths first points equals: { 0 @ 0. 0 @ 10. 10 @ 10. 10 @ 0 }.
	self assert: shape subpaths second points equals: { 10 @ 0. 10 @ 10. 20 @ 10. 20 @ 0 }
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testQuadsGroupsOfFour [
	| shape |
	shape := self shapeOfKind: #quads vertices: ((1 to: 9) collect: [ :each | each @ each ]).
	self assert: shape subpaths size equals: 2.
	self assert: (shape subpaths allSatisfy: #isClosed)
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testSplineVertexPassesThroughItsPoints [
	| shape points |
	builder curveDetail: 5.
	builder beginShape.
	builder splineVertex: 0 @ 0; splineVertex: 50 @ 80; splineVertex: 100 @ 0.
	shape := builder endShape.
	points := shape subpaths first points.
	self assert: points size equals: 11.
	self assert: points first equals: 0 @ 0.
	self assert: (points at: 6) equals: 50 @ 80.
	self assert: points last equals: 100 @ 0
]

{ #category : 'tests - parts' }
B5CustomShapeTests >> testSubpathSegmentsAndArea [
	| square |
	square := B5Subpath closed: { 0 @ 0. 10 @ 0. 10 @ 10. 0 @ 10 }.
	self assert: square segments size equals: 4.
	self assert: square signedArea abs equals: 100.
	self assert: square reversed signedArea equals: square signedArea negated.
	self assert: (B5Subpath open: square points) segments size equals: 3
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testTriangleFanSharesTheFirstVertex [
	| shape |
	shape := self shapeOfKind: #triangleFan vertices: { 0 @ 0. 10 @ 0. 10 @ 10. 0 @ 10 }.
	self assert: shape subpaths size equals: 2.
	self assert: shape subpaths first points equals: { 0 @ 0. 10 @ 0. 10 @ 10 }.
	self assert: shape subpaths second points equals: { 0 @ 0. 10 @ 10. 0 @ 10 }
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testTriangleStripOverlapsTriangles [
	| shape |
	shape := self shapeOfKind: #triangleStrip vertices: { 0 @ 0. 10 @ 0. 0 @ 10. 10 @ 10 }.
	self assert: shape subpaths size equals: 2.
	self assert: shape subpaths second points equals: { 10 @ 0. 0 @ 10. 10 @ 10 }
]

{ #category : 'tests - kinds' }
B5CustomShapeTests >> testTrianglesGroupsOfThreeIgnoringLeftovers [
	| shape |
	shape := self shapeOfKind: #triangles vertices: { 0 @ 0. 10 @ 0. 0 @ 10. 5 @ 5. 6 @ 6 }.
	self assert: shape subpaths size equals: 1.
	self assert: shape subpaths first isClosed
]

{ #category : 'tests - builder' }
B5CustomShapeTests >> testVertexAfterEndContourIsAnError [

	builder beginShape.
	builder vertex: 0 @ 0.
	builder beginContour.
	builder vertex: 1 @ 1.
	builder endContour.
	self should: [ builder vertex: 2 @ 2 ] raise: Error
]

{ #category : 'tests - parts' }
B5CustomShapeTests >> testVerticesAreValuesAndDispatchToTheVisitor [
	| sampler |
	self assert: (B5PointVertex point: 1 @ 2) equals: (B5PointVertex point: 1 @ 2).
	self deny: (B5PointVertex point: 1 @ 2) = (B5SplineVertex point: 1 @ 2).
	self
		assert: (B5BezierVertex control1: 0 @ 0 control2: 1 @ 1 anchor: 2 @ 2)
		equals: (B5BezierVertex control1: 0 @ 0 control2: 1 @ 1 anchor: 2 @ 2).
	sampler := B5PathSampler new.
	self
		assert: (sampler sample: { B5PointVertex point: 3 @ 4. B5PointVertex point: 5 @ 6 })
		equals: { 3 @ 4. 5 @ 6 }
]
