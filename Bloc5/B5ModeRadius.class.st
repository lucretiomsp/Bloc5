"
Uses the position as the center and the size as half of the width and height, p5js rectMode(RADIUS) and ellipseMode(RADIUS).

Pattern: Strategy (concrete strategy of B5Mode). It is a B5ModeCenter that doubles the size.

Usage: B5Circle new mode: #radius; at: 100@100 size: 30  -> a 60x60 circle centered at 100@100
"
Class {
	#name : 'B5ModeRadius',
	#superclass : 'B5ModeCenter',
	#category : 'Bloc5-Modes',
	#package : 'Bloc5',
	#tag : 'Modes'
}

{ #category : 'placing' }
B5ModeRadius >> extentAt: aPoint size: aSizeOrPoint [

	^ aSizeOrPoint asPoint * 2
]
