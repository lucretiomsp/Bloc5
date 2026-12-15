"
I turn a list of B5Vertex into the points of a path.

Pattern: **Visitor**. Every vertex dispatches to me with acceptVisitor:, I answer with the points it stands for: a point vertex is one point, a bezier vertex is **curveDetail** points of the cubic curve that starts at the last point, and a run of consecutive spline vertices is a Catmull-Rom curve through them, sampled curveDetail times per segment.

Usage:
```
B5PathSampler new curveDetail: 10; sample: vertices
```
"
Class {
	#name : 'B5PathSampler',
	#superclass : 'Object',
	#instVars : [
		'points',
		'splineRun',
		'curveDetail'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5PathSampler >> curveDetail [

	^ curveDetail
]

{ #category : 'accessing' }
B5PathSampler >> curveDetail: aNumber [
	"The straight pieces sampled per curve segment"

	curveDetail := aNumber max: 1
]

{ #category : 'private' }
B5PathSampler >> flushSplineRun [
	"Sample the pending spline vertices and start a new run"

	splineRun ifNotEmpty: [
		points add: splineRun first.
		1 to: splineRun size - 1 do: [ :index |
			| segment |
			segment := B5CubicBezier catmullRomAt: index through: splineRun.
			1 to: curveDetail do: [ :step | points add: (segment pointAt: step / curveDetail) ] ] ].
	splineRun := OrderedCollection new
]

{ #category : 'initialization' }
B5PathSampler >> initialize [

	super initialize.
	curveDetail := 20.
	points := OrderedCollection new.
	splineRun := OrderedCollection new
]

{ #category : 'sampling' }
B5PathSampler >> sample: aCollectionOfVertices [
	"The points (an Array) that aCollectionOfVertices draw, in order"

	points := OrderedCollection new.
	splineRun := OrderedCollection new.
	aCollectionOfVertices do: [ :each | each acceptVisitor: self ].
	self flushSplineRun.
	^ points asArray
]

{ #category : 'visiting' }
B5PathSampler >> visitBezierVertex: aBezierVertex [

	| curve |
	self flushSplineRun.
	points ifEmpty: [ ^ self error: 'bezierVertex needs a vertex before it, where the curve starts' ].
	curve := B5CubicBezier
		a: points last
		b: aBezierVertex control1
		c: aBezierVertex control2
		d: aBezierVertex anchor.
	1 to: curveDetail do: [ :step | points add: (curve pointAt: step / curveDetail) ]
]

{ #category : 'visiting' }
B5PathSampler >> visitPointVertex: aPointVertex [

	self flushSplineRun.
	points add: aPointVertex point
]

{ #category : 'visiting' }
B5PathSampler >> visitSplineVertex: aSplineVertex [

	splineRun add: aSplineVertex point
]
