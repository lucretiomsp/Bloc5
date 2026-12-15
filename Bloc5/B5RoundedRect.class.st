"
I am a rectangle with rounded corners, a la p5js **rect(x, y, w, h, tl, tr, br, bl)**.

I am a B5Rect, so I keep its positioning modes (#center, #corner, #radius, #corners) and its default size. The corner radii are kept in a BlCornerRadii, and every change rebuilds the geometry.

Basic creation:
```
B5RoundedRect new
B5RoundedRect new cornerRadius: 12
B5RoundedRect new topLeft: 0 topRight: 30 bottomRight: 0 bottomLeft: 10
```
By default I am black, 60x20, with a radius of 10 on every corner, at the center of a B5Space.
"
Class {
	#name : 'B5RoundedRect',
	#superclass : 'B5Rect',
	#instVars : [
		'cornerRadii'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5RoundedRect class >> cornerRadius: aNumber [

	^ self new cornerRadius: aNumber; yourself
]

{ #category : 'accessing' }
B5RoundedRect >> cornerRadii [
	"The BlCornerRadii of the four corners"

	^ cornerRadii
]

{ #category : 'accessing' }
B5RoundedRect >> cornerRadius: aNumber [
	"p5js rect(x, y, w, h, r): the same radius for the four corners"

	cornerRadii := BlCornerRadii radius: aNumber.
	self refreshGeometry
]

{ #category : 'initialization' }
B5RoundedRect >> initialize [

	super initialize.
	self cornerRadius: 10
]

{ #category : 'geometry' }
B5RoundedRect >> refreshGeometry [

	self geometry: (BlRoundedRectangleGeometry cornerRadii: cornerRadii)
]

{ #category : 'accessing' }
B5RoundedRect >> topLeft: topLeft topRight: topRight bottomRight: bottomRight bottomLeft: bottomLeft [
	"p5js rect(x, y, w, h, tl, tr, br, bl): a radius for each corner"

	cornerRadii := BlCornerRadii new
		               topLeft: topLeft;
		               topRight: topRight;
		               bottomRight: bottomRight;
		               bottomLeft: bottomLeft;
		               yourself.
	self refreshGeometry
]
