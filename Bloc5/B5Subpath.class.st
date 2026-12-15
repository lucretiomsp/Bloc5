"
I am one continuous piece of a path: a list of points, closed or open. A custom shape is a list of subpaths (the outline, its holes, the triangles of a strip, the segments of lines...).

Pattern: **Value object**. I am immutable and I know nothing about Bloc except how to draw myself on a Cairo path context (drawOn:).

Usage:
```
B5Subpath closed: { 0 @ 0. 100 @ 0. 50 @ 80 }.
B5Subpath open: { 0 @ 0. 100 @ 50 }.
```
"
Class {
	#name : 'B5Subpath',
	#superclass : 'Object',
	#instVars : [
		'points',
		'isClosed'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5Subpath class >> closed: aCollectionOfPoints [

	^ self new setPoints: aCollectionOfPoints closed: true
]

{ #category : 'instance creation' }
B5Subpath class >> open: aCollectionOfPoints [

	^ self new setPoints: aCollectionOfPoints closed: false
]

{ #category : 'comparing' }
B5Subpath >> = anObject [

	^ self class == anObject class and: [ isClosed = anObject isClosed and: [ points = anObject points ] ]
]

{ #category : 'converting' }
B5Subpath >> closed [
	"A closed copy of me"

	^ self class closed: points
]

{ #category : 'testing' }
B5Subpath >> containsPoint: aPoint within: aDistance [
	"Whether aPoint is inside me (when closed) or at most aDistance from one of my segments"

	(isClosed and: [ points size > 2 and: [ BlPolygonHitTester doPolygonBy: points include: aPoint ] ])
		ifTrue: [ ^ true ].
	^ self segments anySatisfy: [ :each | aPoint onLineFrom: each key to: each value within: aDistance ]
]

{ #category : 'drawing' }
B5Subpath >> drawOn: aCairoContext [
	"Add me to the path of aCairoContext. A single point is a segment of length 0, so a round cap draws a dot"

	points ifEmpty: [ ^ self ].
	aCairoContext moveTo: points first.
	points size = 1 ifTrue: [ aCairoContext lineTo: points first ].
	points allButFirstDo: [ :each | aCairoContext lineTo: each ].
	isClosed ifTrue: [ aCairoContext closePath ]
]

{ #category : 'comparing' }
B5Subpath >> hash [

	^ points hash bitXor: isClosed hash
]

{ #category : 'testing' }
B5Subpath >> isClosed [

	^ isClosed
]

{ #category : 'accessing' }
B5Subpath >> points [

	^ points
]

{ #category : 'converting' }
B5Subpath >> reversed [
	"A copy of me that goes the other way round. Holes are reversed so the fill leaves them empty"

	^ self class new setPoints: points reverse closed: isClosed
]

{ #category : 'accessing' }
B5Subpath >> segments [
	"The segments of me as associations from point to point (the closing one included when closed)"

	| segments |
	segments := (1 to: points size - 1) collect: [ :index | (points at: index) -> (points at: index + 1) ].
	(isClosed and: [ points size > 2 ]) ifTrue: [ segments := segments copyWith: points last -> points first ].
	^ segments
]

{ #category : 'initialization' }
B5Subpath >> setPoints: aCollectionOfPoints closed: aBoolean [

	points := aCollectionOfPoints asArray.
	isClosed := aBoolean
]

{ #category : 'accessing' }
B5Subpath >> signedArea [
	"The area the points enclose, positive or negative according to the direction (shoelace formula)"

	| sum |
	sum := 0.
	1 to: points size do: [ :index |
		| a b |
		a := points at: index.
		b := points at: index \\ points size + 1.
		sum := sum + (a x * b y) - (b x * a y) ].
	^ sum / 2
]
