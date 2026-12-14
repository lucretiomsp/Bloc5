"
Uses the first point and the size argument as two opposite corners, p5js rectMode(CORNERS) and ellipseMode(CORNERS). The corners can be given in any order.

Pattern: Strategy (concrete strategy of B5Mode). It is a B5ModeCorner whose size argument is the opposite corner.

Usage: B5Rect new mode: #corners; at: 110@60 size: 10@10  -> a 100x50 rectangle at 10@10
"
Class {
	#name : 'B5ModeCorners',
	#superclass : 'B5ModeCorner',
	#category : 'Bloc5-Modes',
	#package : 'Bloc5',
	#tag : 'Modes'
}

{ #category : 'placing' }
B5ModeCorners >> anchorAt: aPoint size: anOppositeCorner [

	^ aPoint min: anOppositeCorner asPoint
]

{ #category : 'placing' }
B5ModeCorners >> extentAt: aPoint size: anOppositeCorner [

	^ (anOppositeCorner asPoint - aPoint) abs
]
