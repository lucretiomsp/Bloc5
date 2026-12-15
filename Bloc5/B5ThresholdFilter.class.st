"
I am p5js filter(THRESHOLD, level): a pixel at least as bright as the level (from 0 to 1, 0.5 by default) becomes white and the others black. Pattern: Template Method (concrete B5PixelFilter).
"
Class {
	#name : 'B5ThresholdFilter',
	#superclass : 'B5PixelFilter',
	#instVars : [
		'level'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5ThresholdFilter >> colorFor: aColor [

	| value |
	value := (self grayOf: aColor) >= level
		         ifTrue: [ 1 ]
		         ifFalse: [ 0 ].
	^ Color r: value g: value b: value alpha: aColor alpha
]

{ #category : 'accessing' }
B5ThresholdFilter >> filterName [

	^ #threshold
]

{ #category : 'initialization' }
B5ThresholdFilter >> initialize [

	super initialize.
	level := 0.5
]

{ #category : 'accessing' }
B5ThresholdFilter >> level [

	^ level
]

{ #category : 'accessing' }
B5ThresholdFilter >> parameter: aLevel [
	"p5js filter(THRESHOLD, level), from 0 to 1"

	level := aLevel
]
