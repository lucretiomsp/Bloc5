"
I am p5js filter(BLUR, radius): every pixel becomes the average of the pixels at most radius away (a box blur, 1 by default). Pattern: Template Method (concrete B5NeighbourhoodFilter).
"
Class {
	#name : 'B5BlurFilter',
	#superclass : 'B5NeighbourhoodFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5BlurFilter >> colorAmong: aCollectionOfColors [

	| count |
	count := aCollectionOfColors size.
	^ Color
		  r: (aCollectionOfColors sum: #red) / count
		  g: (aCollectionOfColors sum: #green) / count
		  b: (aCollectionOfColors sum: #blue) / count
		  alpha: (aCollectionOfColors sum: #alpha) / count
]

{ #category : 'accessing' }
B5BlurFilter >> filterName [

	^ #blur
]

{ #category : 'accessing' }
B5BlurFilter >> parameter: aRadius [
	"p5js filter(BLUR, radius)"

	radius := aRadius max: 1
]
