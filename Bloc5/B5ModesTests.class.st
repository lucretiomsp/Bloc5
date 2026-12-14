Class {
	#name : 'B5ModesTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5ModesTests >> testCalculateCornerCoordinatesForCenter [

	| ellipse |
	ellipse := B5Circle new mode: #center.
	ellipse
		diameter: 50.



	self assert: (ellipse mode calculateCornerCoordinatesFor: 200@100) equals: 175 @ 75
]

{ #category : 'tests' }
B5ModesTests >> testCalculateCornerCoordinatesForCornerMode [

	| mode |
	mode := B5ModeCorner new.


	self
		assert: (mode calculateCornerCoordinatesFor: 100 @ 100)
		equals: 100 @ 100
]

{ #category : 'tests' }
B5ModesTests >> testCornersModeAcceptsAnyCornerOrder [

	| rect |
	rect := B5Rect new mode: #corners; yourself.
	rect at: 110 @ 60 size: 10 @ 10.
	self assert: rect constraints position equals: 10 @ 10.
	self assert: rect constraints horizontal resizer size equals: 100.
	self assert: rect constraints vertical resizer size equals: 50
]

{ #category : 'tests' }
B5ModesTests >> testCornersModePlacesRectBetweenCorners [

	| rect |
	rect := B5Rect new mode: #corners; yourself.
	rect at: 10 @ 10 size: 110 @ 60.
	self assert: rect constraints position equals: 10 @ 10.
	self assert: rect constraints horizontal resizer size equals: 100.
	self assert: rect constraints vertical resizer size equals: 50
]

{ #category : 'tests' }
B5ModesTests >> testCornerModeAtSize [

	| rect |
	rect := B5Rect new mode: #corner; yourself.
	rect at: 20 @ 30 size: 40 @ 10.
	self assert: rect constraints position equals: 20 @ 30.
	self assert: rect constraints horizontal resizer size equals: 40
]

{ #category : 'tests' }
B5ModesTests >> testCenterModeAtSize [

	| rect |
	rect := B5Rect new mode: #center; yourself.
	rect at: 100 @ 100 size: 40 @ 20.
	self assert: rect constraints position equals: 80 @ 90
]

{ #category : 'tests' }
B5ModesTests >> testRadiusModeDoublesTheSize [

	| circle |
	circle := B5Circle new mode: #radius; yourself.
	circle at: 100 @ 100 size: 30.
	self assert: circle constraints horizontal resizer size equals: 60.
	self assert: circle constraints position equals: 70 @ 70
]

{ #category : 'tests' }
B5ModesTests >> testRadiusAndCornersModesAreRegistered [

	self assert: (B5Rect new mode: #radius; yourself) mode class equals: B5ModeRadius.
	self assert: (B5Rect new mode: #corners; yourself) mode class equals: B5ModeCorners
]
