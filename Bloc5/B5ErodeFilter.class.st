"
I am p5js filter(ERODE): every pixel becomes the darkest of its neighbours, so the light areas shrink. Pattern: Template Method (concrete B5NeighbourhoodFilter).
"
Class {
	#name : 'B5ErodeFilter',
	#superclass : 'B5NeighbourhoodFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5ErodeFilter >> colorAmong: aCollectionOfColors [

	^ aCollectionOfColors detectMin: #brightness
]

{ #category : 'accessing' }
B5ErodeFilter >> filterName [

	^ #erode
]
