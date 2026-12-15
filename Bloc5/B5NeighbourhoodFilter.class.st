"
I am the abstract filter that gives each pixel a color computed from the pixels around it, those at most radius away (the border of the image is not wrapped: the neighbours that do not exist are left out).

Pattern: **Template Method**. applyTo: fixes the steps (collect the neighbour colors of every pixel and store the one color the subclass computes from them), and the subclasses redefine the hook colorAmong:.
"
Class {
	#name : 'B5NeighbourhoodFilter',
	#superclass : 'B5ImageFilter',
	#instVars : [
		'radius'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5NeighbourhoodFilter >> applyTo: aForm [

	| result |
	result := aForm copy: aForm boundingBox.
	0 to: aForm height - 1 do: [ :y |
		0 to: aForm width - 1 do: [ :x |
			result colorAt: x @ y put: (self colorAmong: (self neighboursOf: x @ y in: aForm)) ] ].
	^ result
]

{ #category : 'applying' }
B5NeighbourhoodFilter >> colorAmong: aCollectionOfColors [
	"Hook: the color of a pixel whose neighbours (itself included) have aCollectionOfColors"

	^ self subclassResponsibility
]

{ #category : 'initialization' }
B5NeighbourhoodFilter >> initialize [

	super initialize.
	radius := 1
]

{ #category : 'private' }
B5NeighbourhoodFilter >> neighboursOf: aPoint in: aForm [

	| colors |
	colors := OrderedCollection new.
	(aPoint y - radius max: 0) to: (aPoint y + radius min: aForm height - 1) do: [ :y |
		(aPoint x - radius max: 0) to: (aPoint x + radius min: aForm width - 1) do: [ :x |
			colors add: (aForm colorAt: x @ y) ] ].
	^ colors
]

{ #category : 'accessing' }
B5NeighbourhoodFilter >> radius [

	^ radius
]
