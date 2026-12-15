"
Tests of the curves of Phase 2: B5CubicBezier, B5Bezier, B5Spline, and the stroke caps of open shapes.
"
Class {
	#name : 'B5CurvesTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5CurvesTests >> testBezierGeometryUsesTheFourPoints [
	| bezier |
	bezier := B5Bezier anchor1: 0 @ 0 control1: 0 @ 100 control2: 100 @ 100 anchor2: 100 @ 0.
	self assert: bezier geometry class equals: BlBezierCurveGeometry.
	self assert: bezier geometry controlPoints asArray equals: { 0 @ 0. 0 @ 100. 100 @ 100. 100 @ 0 }
]

{ #category : 'tests' }
B5CurvesTests >> testBezierIsOpenShapeWithSquareCap [

	self assert: B5Bezier new capStyle equals: B5StrokeCap square.
	self assert: B5Bezier new outskirts equals: BlOutskirts centered
]

{ #category : 'tests' }
B5CurvesTests >> testBezierPointAndTangent [
	| bezier |
	bezier := B5Bezier anchor1: 0 @ 0 control1: 0 @ 100 control2: 100 @ 100 anchor2: 100 @ 0.
	self assert: (bezier pointAt: 0) equals: 0 @ 0.
	self assert: (bezier pointAt: 1) equals: 100 @ 0.
	self assert: (bezier pointAt: 0.5) equals: 50 @ 75.
	self assert: (bezier tangentAt: 0) equals: 0 @ 300
]

{ #category : 'tests' }
B5CurvesTests >> testCubicBezierEndsAreAnchors [
	| curve |
	curve := B5CubicBezier a: 3 b: 7 c: 11 d: 20.
	self assert: (curve pointAt: 0) equals: 3.
	self assert: (curve pointAt: 1) equals: 20
]

{ #category : 'tests' }
B5CurvesTests >> testCubicBezierEqualityByValue [

	self
		assert: (B5CubicBezier a: 0 b: 1 c: 2 d: 3)
		equals: (B5CubicBezier a: 0 b: 1 c: 2 d: 3)
]

{ #category : 'tests' }
B5CurvesTests >> testCubicBezierNumbersAreBezierPoint [
	"p5js bezierPoint(0, 10, 20, 30, 0.5) is 15 and bezierTangent is 30"

	| curve |
	curve := B5CubicBezier a: 0 b: 10 c: 20 d: 30.
	self assert: (curve pointAt: 0.5) equals: 15.
	self assert: (curve tangentAt: 0.5) equals: 30
]

{ #category : 'tests' }
B5CurvesTests >> testCubicBezierPointsCount [
	| points |
	points := (B5CubicBezier a: 0 b: 10 c: 20 d: 30) pointsCount: 3.
	self assert: points size equals: 4.
	self assert: points first equals: 0.
	self assert: points last equals: 30
]

{ #category : 'tests' }
B5CurvesTests >> testSplineCurveDetailChangesThePieces [
	| spline |
	spline := B5Spline points: { 0 @ 0. 50 @ 50. 100 @ 0 }.
	spline curveDetail: 5.
	self assert: spline vertices size equals: 11.
	spline curveDetail: 0.
	self assert: spline curveDetail equals: 1
]

{ #category : 'tests' }
B5CurvesTests >> testSplineGeometryIsPolyline [

	self assert: B5Spline new geometry class equals: BlPolylineGeometry
]

{ #category : 'tests' }
B5CurvesTests >> testSplineNeedsTwoPoints [

	self should: [ B5Spline new points: { 0 @ 0 } ] raise: Error
]

{ #category : 'tests' }
B5CurvesTests >> testSplinePassesThroughItsPoints [
	| spline vertices |
	spline := B5Spline points: { 0 @ 0. 50 @ 80. 100 @ 0 }.
	spline curveDetail: 10.
	vertices := spline vertices.
	self assert: vertices size equals: 21.
	self assert: vertices first equals: 0 @ 0.
	self assert: (vertices at: 11) equals: 50 @ 80.
	self assert: vertices last equals: 100 @ 0
]
