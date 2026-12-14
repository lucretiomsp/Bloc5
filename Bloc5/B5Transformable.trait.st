"
I give an element the p5js transformation API: translate, rotate, scale, shearX, shearY, applyMatrix, resetMatrix and angleMode.

Pattern: **Trait** (shared behaviour for B5Shape and B5Group, which have different superclasses) over **Command** (B5Transformation held in a B5TransformStack). A p5js transform call becomes a command added to the stack, then updateTransform replays the stack on the Bloc element. A user of the element never sees the stack.

Transforms are composed in the order of the messages. The origin is the top-left corner of the element, as in p5js. Children transform with their parent (Bloc scene graph), which is how a B5Group replaces push/pop.

Angles are in the unit of the angleMode (B5AngleMode), degrees by default.
The class using me must call initializeTransformable from its initialize.

Usage:
```
B5Rect new rotate: 30; translate: 50 @ 0; shearX: 10.
B5Rect new angleMode: B5AngleMode radians; rotate: Float pi / 4.
```
"
Trait {
	#name : 'B5Transformable',
	#instVars : [
		'transformStack',
		'angleMode'
	],
	#category : 'Bloc5-Traits',
	#package : 'Bloc5',
	#tag : 'Traits'
}

{ #category : 'adding' }
B5Transformable >> addTransformation: aB5Transformation [
	"Add a command to the stack and replay the whole stack"

	transformStack add: aB5Transformation.
	self updateTransform
]

{ #category : 'accessing' }
B5Transformable >> angleMode [
	"p5js angleMode(): the unit of the angles given to rotate:, shearX: and shearY:"

	^ angleMode
]

{ #category : 'accessing' }
B5Transformable >> angleMode: aB5AngleMode [
	"p5js angleMode(mode)"

	angleMode := aB5AngleMode
]

{ #category : 'transformations' }
B5Transformable >> applyMatrixA: a b: b c: c d: d e: e f: f [
	"p5js applyMatrix(a, b, c, d, e, f)"

	self addTransformation: (B5ApplyMatrix a: a b: b c: c d: d e: e f: f)
]

{ #category : 'initialization' }
B5Transformable >> initializeTransformable [

	transformStack := B5TransformStack new.
	angleMode := B5AngleMode degrees
]

{ #category : 'transformations' }
B5Transformable >> resetMatrix [
	"p5js resetMatrix()"

	transformStack reset.
	self updateTransform
]

{ #category : 'transformations' }
B5Transformable >> rotate: anAngle [
	"p5js rotate(angle), in the angleMode of the receiver"

	self addTransformation: (B5Rotate degrees: (angleMode toDegrees: anAngle))
]

{ #category : 'transformations' }
B5Transformable >> scale: aNumberOrPoint [
	"p5js scale(s) or scale(x, y)"

	self addTransformation: (B5Scale factor: aNumberOrPoint)
]

{ #category : 'transformations' }
B5Transformable >> shearX: anAngle [
	"p5js shearX(angle), in the angleMode of the receiver"

	self addTransformation: (B5ShearX degrees: (angleMode toDegrees: anAngle))
]

{ #category : 'transformations' }
B5Transformable >> shearY: anAngle [
	"p5js shearY(angle), in the angleMode of the receiver"

	self addTransformation: (B5ShearY degrees: (angleMode toDegrees: anAngle))
]

{ #category : 'accessing' }
B5Transformable >> transformStack [

	^ transformStack
]

{ #category : 'accessing' }
B5Transformable >> transformations [
	"The commands, in order"

	^ transformStack commands
]

{ #category : 'transformations' }
B5Transformable >> translate: aPoint [
	"p5js translate(x, y)"

	self addTransformation: (B5Translate offset: aPoint)
]

{ #category : 'private' }
B5Transformable >> updateTransform [

	self transformDo: [ :t |
		t origin: BlAffineTransformationTopLeftOrigin new.
		transformStack applyTo: t ]
]
