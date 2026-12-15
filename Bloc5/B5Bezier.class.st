"
I am a cubic Bezier curve a la p5js **bezier(x1, y1, x2, y2, x3, y3, x4, y4)**: a first anchor, two control points and a second anchor. Unlike B5Curve (a Catmull-Rom curve through points) the curve does not go through the controls.

I answer p5js **bezierPoint()** and **bezierTangent()** through pointAt: and tangentAt:. The math is in B5CubicBezier (a value object) that I own.

Basic creation:
```
B5Bezier anchor1: 50 @ 200 control1: 50 @ 50 control2: 250 @ 50 anchor2: 250 @ 200
B5Bezier new pointAt: 0.5
```
I am an open shape: fill does not matter, stroke and strokeCap: do. By default the stroke is black and 2 wide.
"
Class {
	#name : 'B5Bezier',
	#superclass : 'B5OpenShape',
	#instVars : [
		'curve'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Bezier class >> anchor1: aPoint control1: aPoint2 control2: aPoint3 anchor2: aPoint4 [

	^ self new anchor1: aPoint control1: aPoint2 control2: aPoint3 anchor2: aPoint4; yourself
]

{ #category : 'accessing' }
B5Bezier >> anchor1: aPoint control1: aPoint2 control2: aPoint3 anchor2: aPoint4 [

	curve := B5CubicBezier a: aPoint b: aPoint2 c: aPoint3 d: aPoint4.
	self refreshGeometry
]

{ #category : 'accessing' }
B5Bezier >> curve [
	"The B5CubicBezier that holds my four points"

	^ curve
]

{ #category : 'initialization' }
B5Bezier >> initialize [

	super initialize.
	self style
		stroke: Color black;
		strokeWeight: 2.
	curve := B5CubicBezier a: 50 @ 200 b: 50 @ 50 c: 250 @ 50 d: 250 @ 200.
	self refreshGeometry
]

{ #category : 'evaluating' }
B5Bezier >> pointAt: t [
	"p5js bezierPoint(): the point of the curve at t, from 0 to 1"

	^ curve pointAt: t
]

{ #category : 'geometry' }
B5Bezier >> refreshGeometry [

	self geometry: (BlBezierCurveGeometry controlPoints: curve controlPoints).
	self buildOpenPathBorder
]

{ #category : 'evaluating' }
B5Bezier >> tangentAt: t [
	"p5js bezierTangent(): the direction of the curve at t, from 0 to 1"

	^ curve tangentAt: t
]
