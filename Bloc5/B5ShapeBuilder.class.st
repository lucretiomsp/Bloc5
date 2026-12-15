"
I build a B5CustomShape step by step, the way p5js does with **beginShape()**, **vertex()**, **bezierVertex()**, **splineVertex()**, **beginContour()**, **endContour()** and **endShape()**.

Pattern: **Builder**. I collect B5Vertex objects (the parts) and, at endShape, I make the product: I sample the vertices into points with a B5PathSampler (**Visitor**), my B5ShapeKind (**Strategy**) cuts the points into B5Subpath, and I answer a B5CustomShape. I forget everything after endShape, so I can build the next shape. I hold no global state: each builder is its own drawing session, and a B5Space or a sketch can own one.

p5js mapping:
- beginShape() / beginShape(kind) -> beginShape, beginShape: #triangles (see B5ShapeKind)
- vertex(x, y) -> vertex: x @ y
- bezierVertex(x2, y2, x3, y3, x4, y4) -> bezierVertex: c1 control2: c2 anchor: a
- splineVertex(x, y) -> splineVertex: x @ y
- beginContour() / endContour() -> beginContour / endContour (holes, only for the default kind)
- endShape() / endShape(CLOSE) -> endShape, endShape: #close
- curveDetail(n) -> curveDetail:

Wrong order (a vertex before beginShape, a vertex after endContour, a contour in a triangles shape, a bezierVertex first) is an error.

Usage:
```
| builder star |
builder := B5ShapeBuilder new.
builder beginShape.
builder vertex: 100 @ 20; vertex: 120 @ 80; vertex: 180 @ 80; vertex: 130 @ 115.
star := builder endShape: #close.
star fill: Color yellow.
```
"
Class {
	#name : 'B5ShapeBuilder',
	#superclass : 'Object',
	#instVars : [
		'kind',
		'contours',
		'current',
		'curveDetail'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'private' }
B5ShapeBuilder >> add: aVertex [

	self ensureBegun.
	current ifNil: [ ^ self error: 'A vertex after endContour: the outline cannot go on' ].
	current add: aVertex
]

{ #category : 'shape' }
B5ShapeBuilder >> beginContour [
	"p5js beginContour(): the next vertices are a hole in the shape"

	self ensureBegun.
	kind allowsContours ifFalse: [ ^ self error: 'beginContour is only for a path, not for ' , kind kindName ].
	current := OrderedCollection new.
	contours add: current
]

{ #category : 'shape' }
B5ShapeBuilder >> beginShape [
	"p5js beginShape(): a free path"

	self beginShape: #path
]

{ #category : 'shape' }
B5ShapeBuilder >> beginShape: aKindOrSymbol [
	"p5js beginShape(kind): aKindOrSymbol is a B5ShapeKind or #path #points #lines #triangles #triangleFan #triangleStrip #quads #quadStrip"

	self isBuilding ifTrue: [ ^ self error: 'beginShape inside a shape: call endShape first' ].
	kind := aKindOrSymbol asB5ShapeKind.
	current := OrderedCollection new.
	contours := OrderedCollection with: current
]

{ #category : 'vertices' }
B5ShapeBuilder >> bezierVertex: aControlPoint control2: anotherControlPoint anchor: anAnchor [
	"p5js bezierVertex(): a cubic curve from the last vertex to anAnchor"

	self ensureBegun.
	kind allowsCurves ifFalse: [ ^ self error: 'bezierVertex is only for a path, not for ' , kind kindName ].
	self add: (B5BezierVertex control1: aControlPoint control2: anotherControlPoint anchor: anAnchor)
]

{ #category : 'accessing' }
B5ShapeBuilder >> curveDetail [

	^ curveDetail
]

{ #category : 'accessing' }
B5ShapeBuilder >> curveDetail: aNumber [
	"p5js curveDetail(n): the straight pieces drawn per curve of the shape"

	curveDetail := aNumber max: 1
]

{ #category : 'shape' }
B5ShapeBuilder >> endContour [
	"p5js endContour()"

	self ensureBegun.
	(current isNil or: [ contours size < 2 ]) ifTrue: [ ^ self error: 'endContour without beginContour' ].
	current := nil
]

{ #category : 'shape' }
B5ShapeBuilder >> endShape [
	"p5js endShape(): the path stays open. Answers the B5CustomShape"

	^ self endShape: B5ShapeEnding open
]

{ #category : 'shape' }
B5ShapeBuilder >> endShape: aShapeEndingOrSymbol [
	"p5js endShape(CLOSE): aShapeEndingOrSymbol is a B5ShapeEnding or #open #close. Answers the B5CustomShape and gets me ready for the next shape"

	| ending samples shape |
	self ensureBegun.
	ending := aShapeEndingOrSymbol asB5ShapeEnding.
	samples := contours collect: [ :vertices |
		B5PathSampler new
			curveDetail: curveDetail;
			sample: vertices ].
	shape := B5CustomShape subpaths: (kind subpathsFrom: samples ending: ending).
	kind configure: shape.
	self reset.
	^ shape
]

{ #category : 'private' }
B5ShapeBuilder >> ensureBegun [

	self isBuilding ifFalse: [ self error: 'Send beginShape first' ]
]

{ #category : 'initialization' }
B5ShapeBuilder >> initialize [

	super initialize.
	curveDetail := 20
]

{ #category : 'testing' }
B5ShapeBuilder >> isBuilding [
	"Whether beginShape was sent and endShape not yet"

	^ kind notNil
]

{ #category : 'accessing' }
B5ShapeBuilder >> kind [
	"The B5ShapeKind of the shape being built, nil if none"

	^ kind
]

{ #category : 'private' }
B5ShapeBuilder >> reset [

	kind := nil.
	contours := nil.
	current := nil
]

{ #category : 'vertices' }
B5ShapeBuilder >> splineVertex: aPoint [
	"p5js splineVertex(): the shape goes smoothly through aPoint (and the other spline vertices that follow)"

	self ensureBegun.
	kind allowsCurves ifFalse: [ ^ self error: 'splineVertex is only for a path, not for ' , kind kindName ].
	self add: (B5SplineVertex point: aPoint)
]

{ #category : 'vertices' }
B5ShapeBuilder >> vertex: aPoint [
	"p5js vertex(x, y)"

	self add: (B5PointVertex point: aPoint)
]
