"
I am p5js filter(OPAQUE): every pixel gets full alpha. Pattern: Template Method (concrete B5PixelFilter).
"
Class {
	#name : 'B5OpaqueFilter',
	#superclass : 'B5PixelFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5OpaqueFilter >> colorFor: aColor [

	^ Color r: aColor red g: aColor green b: aColor blue alpha: 1
]

{ #category : 'accessing' }
B5OpaqueFilter >> filterName [

	^ #opaque
]
