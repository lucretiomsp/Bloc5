"
I am a regular polygon: sides of the same length, vertices on a circle, a la p5js (there is no polygon() in p5js, it is the usual beginShape loop).

Basic creation:
```
B5RegularPolygon new
B5RegularPolygon sides: 5 radius: 80
```
By default I am a black hexagon of radius 50, at the center of a B5Space. The first vertex is at the top.
"
Class {
	#name : 'B5RegularPolygon',
	#superclass : 'B5RadialShape',
	#instVars : [
		'sides',
		'radius'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5RegularPolygon class >> sides: aNumber radius: anotherNumber [

	^ self new sides: aNumber; radius: anotherNumber; yourself
]

{ #category : 'initialization' }
B5RegularPolygon >> initialize [

	sides := 6.
	radius := 50.
	super initialize
]

{ #category : 'geometry' }
B5RegularPolygon >> outerRadius [

	^ radius
]

{ #category : 'accessing' }
B5RegularPolygon >> radius [

	^ radius
]

{ #category : 'accessing' }
B5RegularPolygon >> radius: aNumber [

	radius := aNumber.
	self refreshGeometry
]

{ #category : 'geometry' }
B5RegularPolygon >> radiusAt: anIndex [

	^ radius
]

{ #category : 'accessing' }
B5RegularPolygon >> sides [

	^ sides
]

{ #category : 'accessing' }
B5RegularPolygon >> sides: aNumber [

	aNumber < 3 ifTrue: [ ^ self error: 'A polygon needs at least 3 sides' ].
	sides := aNumber.
	self refreshGeometry
]

{ #category : 'geometry' }
B5RegularPolygon >> vertexCount [

	^ sides
]
