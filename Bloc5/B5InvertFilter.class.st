"
I am p5js filter(INVERT): every channel but the alpha is turned over. Pattern: Template Method (concrete B5PixelFilter).
"
Class {
	#name : 'B5InvertFilter',
	#superclass : 'B5PixelFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5InvertFilter >> colorFor: aColor [

	^ Color r: 1 - aColor red g: 1 - aColor green b: 1 - aColor blue alpha: aColor alpha
]

{ #category : 'accessing' }
B5InvertFilter >> filterName [

	^ #invert
]
