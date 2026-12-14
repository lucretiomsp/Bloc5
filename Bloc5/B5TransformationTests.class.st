"
Tests of Phase 1 transformations: B5Transformation commands, B5TransformStack, B5AngleMode, B5Transformable.
"
Class {
	#name : 'B5TransformationTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5TransformationTests >> testAngleModeConversions [

	self assert: (B5AngleMode degrees toDegrees: 90) equals: 90.
	self assert: (B5AngleMode radians toDegrees: Float pi) closeTo: 180.
	self assert: (B5AngleMode radians fromDegrees: 180) closeTo: Float pi.
	self assert: B5AngleMode degrees equals: B5AngleMode degrees
]

{ #category : 'tests' }
B5TransformationTests >> testApplyMatrixFollowsP5Formula [

	| matrix point |
	matrix := (B5ApplyMatrix a: 1 b: 0 c: 0.5 d: 1 e: 10 f: 20) asBlMatrix.
	point := matrix transformPoint2D: 2 @ 3.
	self assert: point x closeTo: 13.5.
	self assert: point y closeTo: 23
]

{ #category : 'tests' }
B5TransformationTests >> testApplyMatrixIsRecorded [

	| shape |
	shape := B5Rect new applyMatrixA: 1 b: 0 c: 0 d: 1 e: 5 f: 5; yourself.
	self assert: shape transformations size equals: 1.
	self assert: shape transformations first equals: (B5ApplyMatrix a: 1 b: 0 c: 0 d: 1 e: 5 f: 5)
]

{ #category : 'tests' }
B5TransformationTests >> testCommandsAreComparedByValue [

	self assert: (B5Rotate degrees: 10) equals: (B5Rotate degrees: 10).
	self deny: (B5Rotate degrees: 10) = (B5Rotate degrees: 11).
	self deny: (B5ShearX degrees: 10) = (B5ShearY degrees: 10).
	self assert: (B5Translate offset: 1 @ 2) equals: (B5Translate offset: 1 @ 2).
	self assert: (B5Scale factor: 2) equals: (B5Scale factor: 2 @ 2)
]

{ #category : 'tests' }
B5TransformationTests >> testDefaultAngleModeIsDegrees [

	self assert: B5Rect new angleMode equals: B5AngleMode degrees.
	self assert: B5Group new angleMode equals: B5AngleMode degrees
]

{ #category : 'tests' }
B5TransformationTests >> testRadiansRotateIsStoredInDegrees [

	| shape |
	shape := B5Rect new angleMode: B5AngleMode radians; rotate: Float pi / 2; yourself.
	self assert: shape transformations first degrees closeTo: 90
]

{ #category : 'tests' }
B5TransformationTests >> testResetMatrixClearsStack [

	| shape |
	shape := B5Rect new rotate: 10; scale: 2; yourself.
	self assert: shape transformations size equals: 2.
	shape resetMatrix.
	self assert: shape transformations isEmpty
]

{ #category : 'tests' }
B5TransformationTests >> testShapeRecordsCommandsInOrder [

	| shape |
	shape := B5Rect new rotate: 30; translate: 5 @ 5; scale: 2; shearX: 10; shearY: 20; yourself.
	self assert: shape transformations asArray equals: {
			(B5Rotate degrees: 30).
			(B5Translate offset: 5 @ 5).
			(B5Scale factor: 2).
			(B5ShearX degrees: 10).
			(B5ShearY degrees: 20) }
]

{ #category : 'tests' }
B5TransformationTests >> testShearChangesTransformation [

	| shape |
	shape := B5Rect new shearX: 30; yourself.
	self deny: shape transformation isIdentity
]

{ #category : 'tests' }
B5TransformationTests >> testStackAppliesCommandsToBuilder [

	| stack log |
	log := OrderedCollection new.
	stack := B5TransformStack new.
	stack add: (B5Translate offset: 1 @ 1); add: (B5Rotate degrees: 5).
	stack applyTo: (B5RecordingBuilder on: log).
	self assert: log asArray equals: { #translateBy: -> (1 @ 1). #rotateBy: -> 5 }
]

{ #category : 'tests' }
B5TransformationTests >> testStackSizeAndReset [

	| stack |
	stack := B5TransformStack new.
	self assert: stack isEmpty.
	stack add: (B5Rotate degrees: 1).
	self assert: stack size equals: 1.
	stack reset.
	self assert: stack isEmpty
]
