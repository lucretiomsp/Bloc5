"
I am a color a la p5js **p5.Color**: a Pharo Color together with the B5ColorMode it was created in.

Pattern: **Value object** (immutable, compared by value) + **Strategy** (the mode answers the channel readers in its own ranges). Build me with a mode: B5ColorMode>>colorFirst:second:third:, or B5Space>>colorFirst:second:third:. Everything that takes a color in Bloc5 (fill:, stroke:, background:) accepts me, because I answer asColor.

p5js mapping: color(), red(), green(), blue(), alpha(), hue(), saturation(), brightness(), lightness(), lerpColor().

Usage:
```
| red blue |
red := B5ColorMode rgb colorFirst: 255 second: 0 third: 0.
blue := B5ColorMode rgb colorFirst: 0 second: 0 third: 255.
(red lerp: blue amount: 0.5) asColor.
B5Circle new fill: red.
```
"
Class {
	#name : 'B5Color',
	#superclass : 'Object',
	#instVars : [
		'color',
		'mode'
	],
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'instance creation' }
B5Color class >> on: aColor mode: aB5ColorMode [

	^ self new setColor: aColor mode: aB5ColorMode
]

{ #category : 'comparing' }
B5Color >> = anObject [

	^ self class == anObject class and: [ color = anObject asColor and: [ mode = anObject mode ] ]
]

{ #category : 'reading channels' }
B5Color >> alpha [
	"p5js alpha(), in the range of my mode"

	^ mode alphaOf: color
]

{ #category : 'converting' }
B5Color >> asColor [
	"The Pharo Color, what Bloc paints with"

	^ color
]

{ #category : 'reading channels' }
B5Color >> blue [
	"p5js blue()"

	^ mode blueOf: color
]

{ #category : 'reading channels' }
B5Color >> brightness [
	"p5js brightness()"

	^ mode brightnessOf: color
]

{ #category : 'reading channels' }
B5Color >> green [
	"p5js green()"

	^ mode greenOf: color
]

{ #category : 'comparing' }
B5Color >> hash [

	^ color hash bitXor: mode hash
]

{ #category : 'reading channels' }
B5Color >> hue [
	"p5js hue()"

	^ mode hueOf: color
]

{ #category : 'blending' }
B5Color >> lerp: aColor amount: aNumber [
	"p5js lerpColor(self, aColor, amount): 0 answers me, 1 answers aColor. aColor can be a Color or a B5Color. The answer keeps my mode"

	| amount |
	amount := (aNumber max: 0) min: 1.
	^ self class
		  on: (color mixed: 1 - amount with: aColor asColor)
		  mode: mode
]

{ #category : 'reading channels' }
B5Color >> lightness [
	"p5js lightness()"

	^ mode lightnessOf: color
]

{ #category : 'accessing' }
B5Color >> mode [

	^ mode
]

{ #category : 'printing' }
B5Color >> printOn: aStream [

	super printOn: aStream.
	aStream nextPut: $(; print: color; nextPutAll: ' in '; print: mode; nextPut: $)
]

{ #category : 'reading channels' }
B5Color >> red [
	"p5js red()"

	^ mode redOf: color
]

{ #category : 'reading channels' }
B5Color >> saturation [
	"p5js saturation()"

	^ mode saturationOf: color
]

{ #category : 'initialization' }
B5Color >> setColor: aColor mode: aB5ColorMode [

	color := aColor.
	mode := aB5ColorMode
]
