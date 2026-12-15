"
I am a cubic Bezier curve, a value object: four values a (first anchor), b (first control), c (second control) and d (second anchor). The values can be numbers or points, so I answer both p5js **bezierPoint(a, b, c, d, t)** (numbers) and the point of a curve in the plane (points).

Pattern: **Value object**. I know nothing about Bloc: B5Bezier and B5Spline use me to compute points and tangents and to build their geometry.

Usage:
```
(B5CubicBezier a: 0 b: 10 c: 20 d: 30) pointAt: 0.5.
(B5CubicBezier a: 0 @ 0 b: 0 @ 100 c: 100 @ 100 d: 100 @ 0) tangentAt: 0.25.
```
"
Class {
	#name : 'B5CubicBezier',
	#superclass : 'Object',
	#instVars : [
		'a',
		'b',
		'c',
		'd'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5CubicBezier class >> a: anAnchor b: aControl c: anotherControl d: anotherAnchor [

	^ self new setA: anAnchor b: aControl c: anotherControl d: anotherAnchor
]

{ #category : 'instance creation' }
B5CubicBezier class >> catmullRomAt: anIndex through: aCollectionOfPoints [
	"The Catmull-Rom segment between the points anIndex and anIndex + 1. The first and last points are their own neighbours"

	^ self
		  catmullRomFrom: (aCollectionOfPoints at: (anIndex - 1 max: 1))
		  through: (aCollectionOfPoints at: anIndex)
		  to: (aCollectionOfPoints at: anIndex + 1)
		  next: (aCollectionOfPoints at: (anIndex + 2 min: aCollectionOfPoints size))
]

{ #category : 'instance creation' }
B5CubicBezier class >> catmullRomFrom: p0 through: p1 to: p2 next: p3 [
	"The cubic Bezier going from p1 to p2 that a Catmull-Rom spline draws, p0 and p3 being the neighbours"

	^ self
		  a: p1
		  b: p1 + ((p2 - p0) / 6)
		  c: p2 - ((p3 - p1) / 6)
		  d: p2
]

{ #category : 'comparing' }
B5CubicBezier >> = anObject [

	^ self class == anObject class and: [ self controlPoints = anObject controlPoints ]
]

{ #category : 'accessing' }
B5CubicBezier >> controlPoints [
	"The four values in order, as Bloc's BlBezierCurveGeometry wants them"

	^ { a. b. c. d }
]

{ #category : 'comparing' }
B5CubicBezier >> hash [

	^ self controlPoints hash
]

{ #category : 'evaluating' }
B5CubicBezier >> pointAt: t [
	"p5js bezierPoint(): the value at t, from 0 (a) to 1 (d)"

	| u |
	u := 1 - t.
	^ (a * (u * u * u)) + (b * (3 * u * u * t)) + (c * (3 * u * t * t)) + (d * (t * t * t))
]

{ #category : 'evaluating' }
B5CubicBezier >> pointsCount: aNumber [
	"aNumber + 1 points evenly spread in t, from a to d"

	^ (0 to: aNumber) collect: [ :each | self pointAt: each / aNumber ]
]

{ #category : 'initialization' }
B5CubicBezier >> setA: anAnchor b: aControl c: anotherControl d: anotherAnchor [

	a := anAnchor.
	b := aControl.
	c := anotherControl.
	d := anotherAnchor
]

{ #category : 'evaluating' }
B5CubicBezier >> tangentAt: t [
	"p5js bezierTangent(): the derivative at t, a vector (or a number) that points along the curve"

	| u |
	u := 1 - t.
	^ ((b - a) * (3 * u * u)) + ((c - b) * (6 * u * t)) + ((d - c) * (3 * t * t))
]
