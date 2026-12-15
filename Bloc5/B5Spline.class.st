"
I am a smooth curve through any number of points, a la p5js **spline()** (Catmull-Rom). Unlike B5Curve, which draws one segment from four points, I pass through every point of a list.

Each segment between two points is a B5CubicBezier computed from the points around it (the first and last points use themselves as neighbours). **curveDetail:** is the number of straight pieces drawn per segment (the p5js curveDetail()). The geometry is a polyline of these pieces.

Basic creation:
```
B5Spline points: { 50 @ 200. 100 @ 100. 200 @ 250. 300 @ 100 }
B5Spline new curveDetail: 40
```
I am an open shape: stroke and strokeCap: matter. By default the stroke is black and 2 wide.
"
Class {
	#name : 'B5Spline',
	#superclass : 'B5OpenShape',
	#instVars : [
		'points',
		'curveDetail'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Spline class >> points: aCollectionOfPoints [

	^ self new points: aCollectionOfPoints; yourself
]

{ #category : 'geometry' }
B5Spline >> curveDetail [
	"p5js curveDetail(): the straight pieces drawn per segment"

	^ curveDetail
]

{ #category : 'geometry' }
B5Spline >> curveDetail: aNumber [

	curveDetail := aNumber max: 1.
	self refreshGeometry
]

{ #category : 'initialization' }
B5Spline >> initialize [

	super initialize.
	self style
		stroke: Color black;
		strokeWeight: 2.
	curveDetail := 20.
	points := { 50 @ 200. 100 @ 100. 200 @ 250. 300 @ 100 }.
	self refreshGeometry
]

{ #category : 'accessing' }
B5Spline >> points [

	^ points
]

{ #category : 'accessing' }
B5Spline >> points: aCollectionOfPoints [

	aCollectionOfPoints size < 2 ifTrue: [ ^ self error: 'A spline needs at least 2 points' ].
	points := aCollectionOfPoints asArray.
	self refreshGeometry
]

{ #category : 'geometry' }
B5Spline >> refreshGeometry [

	self geometry: (BlPolylineGeometry vertices: self vertices).
	self buildOpenPathBorder
]

{ #category : 'geometry' }
B5Spline >> segmentAt: anIndex [
	"The B5CubicBezier between the points anIndex and anIndex + 1"

	^ B5CubicBezier catmullRomAt: anIndex through: points
]

{ #category : 'geometry' }
B5Spline >> vertices [
	"The points of the polyline: the first point, then curveDetail points for every segment"

	| vertices |
	vertices := OrderedCollection with: points first.
	1 to: points size - 1 do: [ :index |
		| segment |
		segment := self segmentAt: index.
		1 to: curveDetail do: [ :step | vertices add: (segment pointAt: step / curveDetail) ] ].
	^ vertices asArray
]
