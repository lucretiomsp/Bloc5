Class {
	#name : 'B5StrokeCapTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5StrokeCapTests >> testCapAppliesItselfToBorderBuilder [
	| log builder |
	log := OrderedCollection new.
	builder := B5RecordingBuilder on: log.
	{ B5StrokeCap round. B5StrokeCap square. B5StrokeCap project } do: [ :each | each applyTo: builder ].
	self assert: log asArray equals: #( capRound capButt capSquare )
]

{ #category : 'tests' }
B5StrokeCapTests >> testDefaultCapIsSquare [

	self assert: (B5Line from: 0 @ 0 to: 100 @ 0) capStyle equals: B5StrokeCap square
]

{ #category : 'tests' }
B5StrokeCapTests >> testNamedFindsTheCap [

	self assert: (B5StrokeCap named: #round) class equals: B5RoundCap.
	self assert: #project asB5StrokeCap class equals: B5ProjectCap.
	self should: [ B5StrokeCap named: #unknown ] raise: Error
]

{ #category : 'tests' }
B5StrokeCapTests >> testOutskirtsIsCenteredAfterCapSet [
	"regression: caps silently ignored unless outskirts is explicit"
	| line |
	line := B5Line from: 0 @ 0 to: 100 @ 0.
	line strokeCap: #round.
	self assert: line outskirts equals: BlOutskirts centered
]

{ #category : 'tests' }
B5StrokeCapTests >> testStrokeCapAcceptsObjectOrSymbol [
	| line |
	line := B5Line from: 0 @ 0 to: 100 @ 0.
	line strokeCap: B5StrokeCap round.
	self assert: line capStyle equals: B5StrokeCap round.
	line strokeCap: #project.
	self assert: line capStyle equals: B5StrokeCap project
]
