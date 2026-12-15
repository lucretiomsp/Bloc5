"
I am a star: points alternately on an outer and on an inner circle, a la p5js (there is no star() in p5js, it is the classic example of beginShape).

Basic creation:
```
B5Star new
B5Star points: 7 outerRadius: 80 innerRadius: 35
```
By default I am a black five-pointed star, outer radius 50 and inner radius 20, at the center of a B5Space. The first point is at the top.
"
Class {
	#name : 'B5Star',
	#superclass : 'B5RadialShape',
	#instVars : [
		'points',
		'outerRadius',
		'innerRadius'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Star class >> points: aNumber outerRadius: anOuterRadius innerRadius: anInnerRadius [

	^ self new
		  setPoints: aNumber outerRadius: anOuterRadius innerRadius: anInnerRadius;
		  yourself
]

{ #category : 'initialization' }
B5Star >> initialize [

	points := 5.
	outerRadius := 50.
	innerRadius := 20.
	super initialize
]

{ #category : 'accessing' }
B5Star >> innerRadius [

	^ innerRadius
]

{ #category : 'accessing' }
B5Star >> innerRadius: aNumber [

	innerRadius := aNumber.
	self refreshGeometry
]

{ #category : 'accessing' }
B5Star >> outerRadius [

	^ outerRadius
]

{ #category : 'accessing' }
B5Star >> outerRadius: aNumber [

	outerRadius := aNumber.
	self refreshGeometry
]

{ #category : 'accessing' }
B5Star >> points [

	^ points
]

{ #category : 'accessing' }
B5Star >> points: aNumber [

	aNumber < 2 ifTrue: [ ^ self error: 'A star needs at least 2 points' ].
	points := aNumber.
	self refreshGeometry
]

{ #category : 'geometry' }
B5Star >> radiusAt: anIndex [
	"The odd vertices are the points, the even ones are the notches between them"

	^ anIndex odd
		  ifTrue: [ outerRadius ]
		  ifFalse: [ innerRadius ]
]

{ #category : 'initialization' }
B5Star >> setPoints: aNumber outerRadius: anOuterRadius innerRadius: anInnerRadius [

	points := aNumber.
	outerRadius := anOuterRadius.
	innerRadius := anInnerRadius.
	self refreshGeometry
]

{ #category : 'geometry' }
B5Star >> vertexCount [

	^ points * 2
]
