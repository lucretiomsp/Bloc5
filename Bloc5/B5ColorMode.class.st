"
I am the abstract Strategy for a color space and its numeric ranges, a la p5js **colorMode()**. I am also the **Factory** of B5Color: a mode builds colors from numbers expressed in its own ranges.

Pattern: **Strategy** (B5RGBMode, B5HSBMode, B5HSLMode) + **Factory Method** (colorFirst:second:third:alpha: and colorGray:alpha:).

The three channels are named first, second and third because their meaning depends on the mode: red/green/blue, hue/saturation/brightness or hue/saturation/lightness. Each mode owns its four maxima (three channels and alpha), like colorMode(RGB, 1, 1, 1, 1) in p5js. The channel readers (redOf:, hueOf:...) answer a value in the range of the mode.

p5js mapping: colorMode(RGB | HSB | HSL, max...), color(v1, v2, v3, a), red(), green(), blue(), alpha(), hue(), saturation(), brightness(), lightness().

Usage:
```
B5ColorMode rgb colorFirst: 255 second: 0 third: 0.
B5ColorMode hsb colorFirst: 200 second: 80 third: 90.
(B5RGBMode maximum: 1) colorFirst: 1 second: 0.5 third: 0.
```
"
Class {
	#name : 'B5ColorMode',
	#superclass : 'Object',
	#instVars : [
		'maxima'
	],
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'instance creation' }
B5ColorMode class >> hsb [
	"p5js colorMode(HSB)"

	^ B5HSBMode new
]

{ #category : 'instance creation' }
B5ColorMode class >> hsl [
	"p5js colorMode(HSL)"

	^ B5HSLMode new
]

{ #category : 'instance creation' }
B5ColorMode class >> maxima: anArrayOfFourNumbers [
	"p5js colorMode(mode, max1, max2, max3, maxA)"

	^ self new maxima: anArrayOfFourNumbers
]

{ #category : 'instance creation' }
B5ColorMode class >> maximum: aNumber [
	"p5js colorMode(mode, max): the same maximum for the four channels"

	^ self maxima: { aNumber. aNumber. aNumber. aNumber }
]

{ #category : 'instance creation' }
B5ColorMode class >> rgb [
	"p5js colorMode(RGB)"

	^ B5RGBMode new
]

{ #category : 'comparing' }
B5ColorMode >> = anObject [

	^ self class == anObject class and: [ maxima = anObject maxima ]
]

{ #category : 'maxima' }
B5ColorMode >> alphaMaximum [

	^ maxima fourth
]

{ #category : 'reading channels' }
B5ColorMode >> alphaOf: aColor [
	"p5js alpha()"

	^ aColor alpha * self alphaMaximum
]

{ #category : 'maxima' }
B5ColorMode >> blueMaximum [

	^ 255
]

{ #category : 'reading channels' }
B5ColorMode >> blueOf: aColor [
	"p5js blue()"

	^ aColor blue * self blueMaximum
]

{ #category : 'maxima' }
B5ColorMode >> brightnessMaximum [

	^ 100
]

{ #category : 'reading channels' }
B5ColorMode >> brightnessOf: aColor [
	"p5js brightness()"

	^ aColor brightness * self brightnessMaximum
]

{ #category : 'creating colors' }
B5ColorMode >> colorFirst: aNumber second: bNumber third: cNumber [
	"p5js color(v1, v2, v3): opaque"

	^ self colorFirst: aNumber second: bNumber third: cNumber alpha: self alphaMaximum
]

{ #category : 'creating colors' }
B5ColorMode >> colorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [
	"p5js color(v1, v2, v3, a): numbers are in the ranges of this mode"

	^ B5Color
		  on: (self rawColorFirst: aNumber second: bNumber third: cNumber alpha: dNumber)
		  mode: self
]

{ #category : 'creating colors' }
B5ColorMode >> colorGray: aNumber [
	"p5js color(gray): opaque"

	^ self colorGray: aNumber alpha: self alphaMaximum
]

{ #category : 'creating colors' }
B5ColorMode >> colorGray: aNumber alpha: bNumber [
	"p5js color(gray, a)"

	^ B5Color on: (self rawColorGray: aNumber alpha: bNumber) mode: self
]

{ #category : 'maxima' }
B5ColorMode >> defaultMaxima [
	"The four maxima of p5js for this mode"

	^ self subclassResponsibility
]

{ #category : 'maxima' }
B5ColorMode >> greenMaximum [

	^ 255
]

{ #category : 'reading channels' }
B5ColorMode >> greenOf: aColor [
	"p5js green()"

	^ aColor green * self greenMaximum
]

{ #category : 'comparing' }
B5ColorMode >> hash [

	^ self class hash bitXor: maxima hash
]

{ #category : 'maxima' }
B5ColorMode >> hueMaximum [

	^ 360
]

{ #category : 'reading channels' }
B5ColorMode >> hueOf: aColor [
	"p5js hue()"

	^ aColor hue / 360 * self hueMaximum
]

{ #category : 'initialization' }
B5ColorMode >> initialize [

	super initialize.
	maxima := self defaultMaxima
]

{ #category : 'maxima' }
B5ColorMode >> lightnessMaximum [

	^ 100
]

{ #category : 'reading channels' }
B5ColorMode >> lightnessOf: aColor [
	"p5js lightness()"

	^ aColor lightness * self lightnessMaximum
]

{ #category : 'maxima' }
B5ColorMode >> maxima [

	^ maxima
]

{ #category : 'maxima' }
B5ColorMode >> maxima: anArrayOfFourNumbers [

	anArrayOfFourNumbers size = 4 ifFalse: [ ^ self error: 'A color mode needs 4 maxima' ].
	maxima := anArrayOfFourNumbers asArray
]

{ #category : 'printing' }
B5ColorMode >> printOn: aStream [

	super printOn: aStream.
	aStream nextPut: $(.
	maxima do: [ :each | aStream print: each ] separatedBy: [ aStream space ].
	aStream nextPut: $)
]

{ #category : 'creating colors' }
B5ColorMode >> rawColorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [
	"Answer a Pharo Color from numbers in my ranges"

	^ self subclassResponsibility
]

{ #category : 'creating colors' }
B5ColorMode >> rawColorGray: aNumber alpha: bNumber [
	"Answer the Pharo Color of a gray level in my range"

	^ self subclassResponsibility
]

{ #category : 'maxima' }
B5ColorMode >> redMaximum [

	^ 255
]

{ #category : 'reading channels' }
B5ColorMode >> redOf: aColor [
	"p5js red()"

	^ aColor red * self redMaximum
]

{ #category : 'maxima' }
B5ColorMode >> saturationMaximum [

	^ 100
]

{ #category : 'reading channels' }
B5ColorMode >> saturationOf: aColor [
	"p5js saturation(), in the HSB meaning. B5HSLMode answers the HSL one"

	^ aColor saturation * self saturationMaximum
]
