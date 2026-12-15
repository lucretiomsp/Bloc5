"
Tests of Phase 4 vectors: B5Vector (p5.Vector).
"
Class {
	#name : 'B5VectorTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5VectorTests >> testAddSubMultDiv [

	| a b |
	a := B5Vector x: 1 y: 2 z: 3.
	b := B5Vector x: 4 y: 5 z: 6.
	self assert: (a add: b) equals: (B5Vector x: 5 y: 7 z: 9).
	self assert: (b sub: a) equals: (B5Vector x: 3 y: 3 z: 3).
	self assert: (a mult: 2) equals: (B5Vector x: 2 y: 4 z: 6).
	self assert: (b div: 2) equals: (B5Vector x: 2 y: 5 / 2 z: 3).
	self should: [ a div: 0 ] raise: ZeroDivide
]

{ #category : 'tests' }
B5VectorTests >> testAngleBetweenIsSigned [

	| x y |
	x := B5Vector x: 1 y: 0.
	y := B5Vector x: 0 y: 1.
	self assert: (x angleBetween: y) closeTo: Float pi / 2.
	self assert: (y angleBetween: x) closeTo: Float pi / -2.
	self assert: (x angleBetween: B5Vector zero) equals: 0
]

{ #category : 'tests' }
B5VectorTests >> testArrayAndPoint [

	| v |
	v := B5Vector x: 1 y: 2.
	self assert: v array equals: #( 1 2 0 ).
	self assert: v asPoint equals: 1 @ 2.
	self assert: (3 @ 4) asB5Vector equals: (B5Vector x: 3 y: 4 z: 0)
]

{ #category : 'tests' }
B5VectorTests >> testClampToZero [

	| v |
	v := (B5Vector x: 1 y: 0) rotate: Float pi / 2.
	self deny: v x = 0.
	self assert: v clampToZero x equals: 0.
	self assert: v clampToZero y closeTo: 1
]

{ #category : 'tests' }
B5VectorTests >> testCrossAndDot [

	| x y |
	x := B5Vector x: 1 y: 0 z: 0.
	y := B5Vector x: 0 y: 1 z: 0.
	self assert: (x cross: y) equals: (B5Vector x: 0 y: 0 z: 1).
	self assert: (x dot: y) equals: 0.
	self assert: (x dot: x) equals: 1
]

{ #category : 'tests' }
B5VectorTests >> testDistAndMag [

	| v |
	v := B5Vector x: 3 y: 4.
	self assert: v mag closeTo: 5.
	self assert: v magSq equals: 25.
	self assert: (v dist: B5Vector zero) closeTo: 5.
	self assert: (3 magnitudeWith: 4) closeTo: 5
]

{ #category : 'tests' }
B5VectorTests >> testEqualityAndImmutability [

	| a b |
	a := B5Vector x: 1 y: 2 z: 3.
	b := B5Vector x: 1 y: 2 z: 3.
	self assert: a equals: b.
	self assert: a hash equals: b hash.
	a add: b.
	self assert: a equals: b.
	self assert: a copy equals: a
]

{ #category : 'tests' }
B5VectorTests >> testFromAngle [

	self assert: (B5Vector fromAngle: 0) closeTo: (B5Vector x: 1 y: 0).
	self assert: (B5Vector fromAngle: Float pi / 2 length: 3) closeTo: (B5Vector x: 0 y: 3).
	self assert: (B5Vector fromAngles: Float pi / 2 phi: 0) closeTo: (B5Vector x: 0 y: 0 z: 1)
]

{ #category : 'tests' }
B5VectorTests >> testHeadingAndRotate [

	| v |
	v := B5Vector x: 1 y: 1.
	self assert: v heading closeTo: Float pi / 4.
	self assert: (v headingIn: B5AngleMode degrees) closeTo: 45.
	self assert: ((B5Vector x: 1 y: 0) rotate: Float pi / 2) closeTo: (B5Vector x: 0 y: 1).
	self assert: ((B5Vector x: 1 y: 0) rotate: 90 in: B5AngleMode degrees) closeTo: (B5Vector x: 0 y: 1).
	self assert: (v setHeading: 0) closeTo: (B5Vector x: 2 sqrt y: 0)
]

{ #category : 'tests' }
B5VectorTests >> testLerp [

	| a b |
	a := B5Vector x: 0 y: 0.
	b := B5Vector x: 10 y: 20.
	self assert: (a lerp: b amount: 0.5) equals: (B5Vector x: 5 y: 10 z: 0).
	self assert: (a lerp: b amount: 0) equals: a.
	self assert: (a lerp: b amount: 1) equals: b
]

{ #category : 'tests' }
B5VectorTests >> testLimitSetMagNormalize [

	| v |
	v := B5Vector x: 3 y: 4.
	self assert: v normalize mag closeTo: 1.
	self assert: (v setMag: 10) closeTo: (B5Vector x: 6 y: 8).
	self assert: (v limit: 1) mag closeTo: 1.
	self assert: (v limit: 10) equals: v.
	self assert: B5Vector zero normalize equals: B5Vector zero
]

{ #category : 'tests' }
B5VectorTests >> testRandomVectorsAreUnit [

	| source |
	source := B5RandomSource uniformSeed: 3.
	10 timesRepeat: [
		self assert: (B5Vector random2DUsing: source) mag closeTo: 1.
		self assert: (B5Vector random3DUsing: source) mag closeTo: 1 ]
]

{ #category : 'tests' }
B5VectorTests >> testReflect [

	| v |
	v := B5Vector x: 1 y: -1.
	self assert: (v reflect: (B5Vector x: 0 y: 1)) closeTo: (B5Vector x: 1 y: 1)
]

{ #category : 'tests' }
B5VectorTests >> testRem [

	self assert: ((B5Vector x: 7 y: 8 z: 9) rem: (B5Vector x: 4 y: 5 z: 6)) equals: (B5Vector x: 3 y: 3 z: 3)
]

{ #category : 'tests' }
B5VectorTests >> testSlerp [

	| a b middle |
	a := B5Vector x: 1 y: 0.
	b := B5Vector x: 0 y: 1.
	middle := a slerp: b amount: 0.5.
	self assert: middle mag closeTo: 1.
	self assert: middle heading closeTo: Float pi / 4.
	self assert: (a slerp: b amount: 0) closeTo: a.
	self assert: (a slerp: b amount: 1) closeTo: b.
	self assert: ((B5Vector x: 1 y: 0) slerp: (B5Vector x: 3 y: 0) amount: 0.5) closeTo: (B5Vector x: 2 y: 0)
]

{ #category : 'tests' }
B5VectorTests >> testSpaceCreatesVectors [

	| space |
	space := B5Space new.
	self assert: (space createVectorX: 1 y: 2) equals: (B5Vector x: 1 y: 2 z: 0).
	self assert: (space createVectorX: 1 y: 2 z: 3) equals: (B5Vector x: 1 y: 2 z: 3)
]
