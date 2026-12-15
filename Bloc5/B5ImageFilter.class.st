"
I am the abstract root of the filters of an image, a la p5js **filter()** and **tint()**. A filter turns a Form into a new Form and never changes the one it is given.

Pattern: **Decorator / Chain of Responsibility**. Filters can be joined with a comma, `B5ImageFilter gray , B5ImageFilter invert`, into a B5FilterChain, which is a filter too, so a chain can be used wherever a filter is. B5NoFilter is the **Null Object** that changes nothing. Below me there are two **Template Methods**: B5PixelFilter (each pixel becomes a new color by itself) and B5NeighbourhoodFilter (each pixel becomes a color computed from the pixels around it). B5ImageFilter class>>named: is a **Factory Method**.

p5js mapping (filterName):
- filter(GRAY) -> #gray, filter(INVERT) -> #invert, filter(OPAQUE) -> #opaque
- filter(THRESHOLD, level) -> #threshold, filter(POSTERIZE, levels) -> #posterize
- filter(BLUR, radius) -> #blur, filter(ERODE) -> #erode, filter(DILATE) -> #dilate
- tint(color) -> #tint, mask(image) -> #mask (B5MaskFilter, built with the mask)
Filters with a number (threshold, posterize, blur) get it with parameter:. Shaders (filter(shader)) are deferred.

Usage:
```
B5ImageFilter threshold: 0.4.
(B5ImageFilter named: #blur) parameter: 3; yourself.
(B5ImageFilter gray , (B5ImageFilter posterize: 3)) applyTo: aForm.
```
"
Class {
	#name : 'B5ImageFilter',
	#superclass : 'Object',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'instance creation' }
B5ImageFilter class >> blur [
	"p5js filter(BLUR)"

	^ B5BlurFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> blur: aRadius [
	"p5js filter(BLUR, radius)"

	^ B5BlurFilter new parameter: aRadius
]

{ #category : 'instance creation' }
B5ImageFilter class >> dilate [
	"p5js filter(DILATE): the light areas grow"

	^ B5DilateFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> erode [
	"p5js filter(ERODE): the light areas shrink"

	^ B5ErodeFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> gray [
	"p5js filter(GRAY)"

	^ B5GrayFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> invert [
	"p5js filter(INVERT)"

	^ B5InvertFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> named: aSymbol [
	"Factory Method: answer the filter whose filterName is aSymbol, with its default parameter"

	^ (self allSubclasses detect: [ :each | each new filterName == aSymbol ] ifNone: [ self error: 'Unknown image filter: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5ImageFilter class >> none [
	"The filter that changes nothing"

	^ B5NoFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> opaque [
	"p5js filter(OPAQUE): every pixel gets full alpha"

	^ B5OpaqueFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> posterize: aNumberOfLevels [
	"p5js filter(POSTERIZE, levels)"

	^ B5PosterizeFilter new parameter: aNumberOfLevels
]

{ #category : 'instance creation' }
B5ImageFilter class >> threshold [
	"p5js filter(THRESHOLD): level 0.5"

	^ B5ThresholdFilter new
]

{ #category : 'instance creation' }
B5ImageFilter class >> threshold: aLevel [
	"p5js filter(THRESHOLD, level): aLevel from 0 to 1"

	^ B5ThresholdFilter new parameter: aLevel
]

{ #category : 'instance creation' }
B5ImageFilter class >> tint: aColor [
	"p5js tint(color)"

	^ B5TintFilter color: aColor
]

{ #category : 'chaining' }
B5ImageFilter >> , aFilter [
	"A chain that applies me and then aFilter"

	^ B5FilterChain with: self with: aFilter
]

{ #category : 'applying' }
B5ImageFilter >> applyTo: aForm [
	"Answer a new Form, like aForm and filtered by me"

	^ self subclassResponsibility
]

{ #category : 'converting' }
B5ImageFilter >> asB5ImageFilter [
	"Double dispatch with Symbol>>asB5ImageFilter, so filter: accepts both without type tests"

	^ self
]

{ #category : 'accessing' }
B5ImageFilter >> filterName [
	"The p5js-like name of this filter as a symbol, nil when it has none"

	^ nil
]

{ #category : 'accessing' }
B5ImageFilter >> filters [
	"The filters I am made of, in the order they are applied. A single filter is its own chain of one"

	^ { self }
]

{ #category : 'accessing' }
B5ImageFilter >> parameter: aNumber [
	"The number of p5js filter(kind, number). Only the filters that have one redefine this"

	^ self error: self class name , ' takes no parameter'
]
