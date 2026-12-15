"
I am p5js filter(GRAY): every pixel becomes its gray. Pattern: Template Method (concrete B5PixelFilter).
"
Class {
	#name : 'B5GrayFilter',
	#superclass : 'B5PixelFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5GrayFilter >> colorFor: aColor [

	| gray |
	gray := self grayOf: aColor.
	^ Color r: gray g: gray b: gray alpha: aColor alpha
]

{ #category : 'accessing' }
B5GrayFilter >> filterName [

	^ #gray
]
