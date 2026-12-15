"
I am p5js filter(POSTERIZE, levels): every channel keeps only a number of levels (at least 2, 4 by default). Pattern: Template Method (concrete B5PixelFilter).
"
Class {
	#name : 'B5PosterizeFilter',
	#superclass : 'B5PixelFilter',
	#instVars : [
		'levels'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'private' }
B5PosterizeFilter >> channel: aNumber [

	^ (aNumber * (levels - 1)) rounded / (levels - 1)
]

{ #category : 'applying' }
B5PosterizeFilter >> colorFor: aColor [

	^ Color
		  r: (self channel: aColor red)
		  g: (self channel: aColor green)
		  b: (self channel: aColor blue)
		  alpha: aColor alpha
]

{ #category : 'accessing' }
B5PosterizeFilter >> filterName [

	^ #posterize
]

{ #category : 'initialization' }
B5PosterizeFilter >> initialize [

	super initialize.
	levels := 4
]

{ #category : 'accessing' }
B5PosterizeFilter >> levels [

	^ levels
]

{ #category : 'accessing' }
B5PosterizeFilter >> parameter: aNumberOfLevels [
	"p5js filter(POSTERIZE, levels)"

	levels := aNumberOfLevels max: 2
]
