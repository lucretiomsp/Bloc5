"
Tests of B5Group, the Composite that replaces push and pop.
"
Class {
	#name : 'B5GroupTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5GroupTests >> testAddAppendsShape [

	| group |
	group := B5Group new.
	group add: B5Circle new.
	self assert: group shapes size equals: 1
]

{ #category : 'tests' }
B5GroupTests >> testChildKeepsOwnStyle [

	| circle group |
	circle := B5Circle new fill: Color red; yourself.
	group := B5Group with: { circle }.
	group rotate: 20.
	self assert: circle fill equals: Color red.
	self assert: circle transformations isEmpty
]

{ #category : 'tests' }
B5GroupTests >> testGroupHoldsShapes [

	| circle rect group |
	circle := B5Circle new.
	rect := B5Rect new.
	group := B5Group with: { circle. rect }.
	self assert: group shapes equals: { circle. rect }.
	self assert: circle parent equals: group
]

{ #category : 'tests' }
B5GroupTests >> testGroupIsTransparentAndNotClipping [

	| group |
	group := B5Group new.
	self assert: group background paint color equals: Color transparent.
	self deny: group clipChildren
]

{ #category : 'tests' }
B5GroupTests >> testGroupTransformsLikeAShape [

	| group |
	group := B5Group new rotate: 15; translate: 10 @ 0; yourself.
	self assert: group transformations size equals: 2.
	self deny: group transformation isIdentity
]

{ #category : 'tests' }
B5GroupTests >> testGroupsNest [

	| inner outer |
	inner := B5Group with: { B5Circle new }.
	outer := B5Group with: { inner. B5Rect new }.
	self assert: outer shapes size equals: 2.
	self assert: inner parent equals: outer
]
