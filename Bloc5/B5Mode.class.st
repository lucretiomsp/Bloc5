"
Abstract superclass to implement how ellipses, circles and arcs are drawn, a la p5js **rectMode()** and **ellipseMode()**.

Pattern: **Strategy** (B5ModeCenter, B5ModeCorner, B5ModeRadius, B5ModeCorners) with a **Template Method**: place:at:size: fixes the steps (extent, then position) and the subclasses redefine the two hooks extentAt:size: and anchorAt:size:.

p5js mapping: CENTER -> #center, CORNER -> #corner, RADIUS -> #radius, CORNERS -> #corners.

Usage:
```
B5Rect new mode: #corners; at: 10@10 size: 110@60.
B5Circle new mode: #radius; at: 100@100 size: 30.
```
"
Class {
	#name : 'B5Mode',
	#superclass : 'Object',
	#instVars : [
		'child',
		'cornerCoordinates'
	],
	#category : 'Bloc5-Modes',
	#package : 'Bloc5',
	#tag : 'Modes'
}

{ #category : 'placing' }
B5Mode >> anchorAt: aPoint size: aSizeOrPoint [
	"Hook of place:at:size:. The point handed to the shape position:, which then applies this mode. By default the first point"

	^ aPoint
]

{ #category : 'calcul' }
B5Mode >> calculateCornerCoordinates [

self subclassResponsibility 
]

{ #category : 'calcul' }
B5Mode >> calculateCornerCoordinatesFor: aPoint [

	self subclassResponsibility
]

{ #category : 'calcul' }
B5Mode >> child [ 

^ child
]

{ #category : 'calcul' }
B5Mode >> child: aB5Shape [

	child := aB5Shape
]

{ #category : 'placing' }
B5Mode >> extentAt: aPoint size: aSizeOrPoint [
	"Hook of place:at:size:. The extent of the shape. By default the second argument as a width and height"

	^ aSizeOrPoint asPoint
]

{ #category : 'placing' }
B5Mode >> place: aShape at: aPoint size: aSizeOrPoint [
	"Template Method of p5js rect(x, y, w, h) and its siblings: set the extent first, since the position depends on it, then the position"

	aShape extent: (self extentAt: aPoint size: aSizeOrPoint).
	aShape position: (self anchorAt: aPoint size: aSizeOrPoint)
]
