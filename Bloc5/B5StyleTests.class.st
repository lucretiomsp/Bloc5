"
Tests of Phase 1 stroke style: B5Style, B5StrokeJoin, noStroke, strokeJoin:.
"
Class {
	#name : 'B5StyleTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5StyleTests >> testDefaultStyle [

	| style |
	style := B5Style new.
	self assert: style fill equals: Color black.
	self assert: style stroke equals: Color black.
	self assert: style strokeWeight equals: 0.
	self assert: style strokeJoin equals: B5StrokeJoin miter.
	self assert: style colorMode equals: B5ColorMode rgb
]

{ #category : 'tests' }
B5StyleTests >> testFillAcceptsB5Color [

	| shape color |
	color := B5ColorMode rgb colorFirst: 255 second: 0 third: 0.
	shape := B5Rect new fill: color.
	self assert: shape fill equals: Color red.
	self assert: shape background paint color equals: Color red
]

{ #category : 'tests' }
B5StyleTests >> testNoFillIsTransparent [

	self assert: B5Rect new noFill fill equals: Color transparent
]

{ #category : 'tests' }
B5StyleTests >> testNoStrokeThenStrokeBringsItBack [

	| shape |
	shape := B5Rect new strokeWeight: 4; stroke: Color red; noStroke; yourself.
	self assert: shape stroke equals: Color transparent.
	self assert: shape border paint color equals: Color transparent.
	shape stroke: Color blue.
	self assert: shape border paint color equals: Color blue.
	self assert: shape border width equals: 4
]

{ #category : 'tests' }
B5StyleTests >> testShapesDoNotShareStyle [

	| a b |
	a := B5Rect new stroke: Color red; yourself.
	b := B5Rect new.
	self deny: a style == b style.
	self assert: b stroke equals: Color black
]

{ #category : 'tests' }
B5StyleTests >> testStrokeJoinAppliedToBorder [

	| shape |
	shape := B5Rect new strokeWeight: 6; stroke: Color red; strokeJoin: B5StrokeJoin round; yourself.
	self assert: shape border style lineJoin equals: BlStrokeLineJoin round.
	shape strokeJoin: B5StrokeJoin bevel.
	self assert: shape border style lineJoin equals: BlStrokeLineJoin bevel.
	shape strokeJoin: B5StrokeJoin miter.
	self assert: shape border style lineJoin equals: BlStrokeLineJoin miter
]

{ #category : 'tests' }
B5StyleTests >> testStrokeJoinAppliedToOpenShape [

	| line |
	line := B5Line from: 0 @ 0 to: 100 @ 0.
	line strokeCap: #round; strokeJoin: #bevel.
	self assert: line border style lineJoin equals: BlStrokeLineJoin bevel.
	self assert: line outskirts equals: BlOutskirts centered
]

{ #category : 'tests' }
B5StyleTests >> testStrokeJoinByName [

	self assert: (B5StrokeJoin named: #round) equals: B5StrokeJoin round.
	self assert: #bevel asB5StrokeJoin equals: B5StrokeJoin bevel.
	self assert: B5StrokeJoin miter joinName equals: #miter.
	self should: [ B5StrokeJoin named: #nope ] raise: Error
]

{ #category : 'tests' }
B5StyleTests >> testStrokeJoinDefaultIsMiter [

	self assert: B5Rect new strokeJoin equals: B5StrokeJoin miter
]

{ #category : 'tests' }
B5StyleTests >> testStrokeJoinSymbolAccepted [

	self assert: (B5Rect new strokeJoin: #round; yourself) strokeJoin equals: B5StrokeJoin round
]
