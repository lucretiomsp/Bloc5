"
I am a cubic Bezier step, p5js **bezierVertex(x2, y2, x3, y3, x4, y4)**: two control points and the anchor where the curve ends. The curve starts at the vertex before me, so I cannot be the first vertex of a shape.
"
Class {
	#name : 'B5BezierVertex',
	#superclass : 'B5Vertex',
	#instVars : [
		'control1',
		'control2',
		'anchor'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5BezierVertex class >> control1: aPoint control2: anotherPoint anchor: anAnchor [

	^ self new setControl1: aPoint control2: anotherPoint anchor: anAnchor
]

{ #category : 'comparing' }
B5BezierVertex >> = anObject [

	^ self class == anObject class and: [
		  control1 = anObject control1 and: [ control2 = anObject control2 and: [ anchor = anObject anchor ] ] ]
]

{ #category : 'visiting' }
B5BezierVertex >> acceptVisitor: aVisitor [

	^ aVisitor visitBezierVertex: self
]

{ #category : 'accessing' }
B5BezierVertex >> anchor [

	^ anchor
]

{ #category : 'accessing' }
B5BezierVertex >> control1 [

	^ control1
]

{ #category : 'accessing' }
B5BezierVertex >> control2 [

	^ control2
]

{ #category : 'comparing' }
B5BezierVertex >> hash [

	^ (control1 hash bitXor: control2 hash) bitXor: anchor hash
]

{ #category : 'initialization' }
B5BezierVertex >> setControl1: aPoint control2: anotherPoint anchor: anAnchor [

	control1 := aPoint asPoint.
	control2 := anotherPoint asPoint.
	anchor := anAnchor asPoint
]
