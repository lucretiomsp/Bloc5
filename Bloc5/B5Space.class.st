"
A BlSpace used to display the examples.

Phase 1 adds, a la p5js:
  background: aColor   - paint the background (Color or B5Color)
  clear                - remove every shape and make the background transparent
  colorMode: aMode     - B5ColorMode rgb, hsb or hsl, used by the color creation messages
  colorFirst:second:third: / colorGray: - p5js color(), answer a B5Color in the current mode
The space owns a B5Style, which holds its color mode.

Phase 4 adds, a la p5js:
  randomSource / randomSource:  - the B5RandomSource behind random(); replace it to change the distribution
  noiseSource / noiseSource:    - the B5NoiseSource behind noise()
  randomSeed: / noiseSeed:      - p5js randomSeed() and noiseSeed()
  noiseDetail:falloff:          - p5js noiseDetail()
  createVectorX:y: (z:)         - p5js createVector()

Phase 7 adds, a la p5js:
  controls                      - the B5ControlFactory: createButton:, createCheckbox:checked:, createSlider:max:value:step:, createInput:
"
Class {
	#name : 'B5Space',
	#superclass : 'BlSpace',
	#traits : 'B5EventHandler',
	#classTraits : 'B5EventHandler classTrait',
	#instVars : [
		'frameRate',
		'mousePosition',
		'style',
		'randomSource',
		'noiseSource',
		'controls'
	],
	#category : 'Bloc5-Space',
	#package : 'Bloc5',
	#tag : 'Space'
}

{ #category : 'accessing' }
B5Space class >> centerCoordinates [

	^ self  extent / 2
]

{ #category : 'accessing' }
B5Space class >> extent [
	"fixed extent"

	^ 600 @ 600
]

{ #category : 'adding' }
B5Space >> addChild: aBlEelement [

"convenience method"

self root addChild: aBlEelement
]

{ #category : 'adding' }
B5Space >> addChildren: aCollection [ 
	self root addChildren: aCollection 
]

{ #category : 'background' }
B5Space >> background: aColor [
	"p5js background(color). aColor is a Color or a B5Color"

	self root background: aColor asColor
]

{ #category : 'accessing' }
B5Space >> centerCoordinates [

	^ self class centerCoordinates
]

{ #category : 'background' }
B5Space >> clear [
	"p5js clear(): remove every shape and make the background transparent"

	self root removeChildren.
	self root background: Color transparent
]

{ #category : 'color' }
B5Space >> colorFirst: aNumber second: bNumber third: cNumber [
	"p5js color(v1, v2, v3), in the current color mode"

	^ self colorMode colorFirst: aNumber second: bNumber third: cNumber
]

{ #category : 'color' }
B5Space >> colorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [
	"p5js color(v1, v2, v3, a), in the current color mode"

	^ self colorMode colorFirst: aNumber second: bNumber third: cNumber alpha: dNumber
]

{ #category : 'color' }
B5Space >> colorGray: aNumber [
	"p5js color(gray), in the current color mode"

	^ self colorMode colorGray: aNumber
]

{ #category : 'color' }
B5Space >> colorMode [
	"p5js colorMode(): the current B5ColorMode"

	^ style colorMode
]

{ #category : 'color' }
B5Space >> colorMode: aB5ColorMode [
	"p5js colorMode(mode)"

	style colorMode: aB5ColorMode
]

{ #category : 'controls' }
B5Space >> controls [
	"The B5ControlFactory of the space: createButton:, createCheckbox:checked:, createSlider:max:value:step:, createInput:"

	^ controls
]

{ #category : 'text' }
B5Space >> availableFonts [
	"The names of the font families that textFont: accepts, the loaded ones included"

	^ B5FontLoader new availableFamilies
]

{ #category : 'text' }
B5Space >> loadFont: aPathOrFileReference [
	"p5js loadFont(path): a B5Font of the file, usable with textFont:"

	^ B5Font loadFrom: aPathOrFileReference
]

{ #category : 'math' }
B5Space >> createVectorX: xNumber y: yNumber [
	"p5js createVector(x, y)"

	^ B5Vector x: xNumber y: yNumber
]

{ #category : 'math' }
B5Space >> createVectorX: xNumber y: yNumber z: zNumber [
	"p5js createVector(x, y, z)"

	^ B5Vector x: xNumber y: yNumber z: zNumber
]

{ #category : 'animation' }
B5Space >> drawAnimation: aBlock [

	| task |
	task := BlRepeatedTaskAction new
		        delay: (1000 / frameRate) milliSeconds ;
		        action: aBlock;
		        yourself.
	self enqueueTask: task
]

{ #category : 'accessing' }
B5Space >> frameRate [

	^ frameRate
]

{ #category : 'accessing' }
B5Space >> frameRate: anObject [

	frameRate := anObject
]

{ #category : 'initialization' }
B5Space >> initialize [

	super initialize.
	style := B5Style new.
	self extent: self class extent.
	self frameRate: 60.
	randomSource := B5RandomSource uniform.
	noiseSource := B5NoiseSource perlin.
	controls := B5ControlFactory new.
	self root background: Color white.
	mousePosition := 0@0.
self root addEventHandlerOn: BlMouseMoveEvent do: [ :event |
    mousePosition := event localPosition ]
]

{ #category : 'accessing' }
B5Space >> mousePosition [
    ^ mousePosition

]

{ #category : 'accessing' }
B5Space >> mouseX [
    ^ mousePosition x

]

{ #category : 'accessing' }
B5Space >> mouseY [
    ^ mousePosition y
]

{ #category : 'math' }
B5Space >> noiseDetail: anInteger falloff: aNumber [
	"p5js noiseDetail(lod, falloff)"

	noiseSource octaves: anInteger falloff: aNumber
]

{ #category : 'math' }
B5Space >> noiseSeed: anInteger [
	"p5js noiseSeed(seed)"

	noiseSource seed: anInteger
]

{ #category : 'math' }
B5Space >> noiseSource [
	"The B5NoiseSource of the space (Perlin noise by default)"

	^ noiseSource
]

{ #category : 'math' }
B5Space >> noiseSource: aB5NoiseSource [

	noiseSource := aB5NoiseSource
]

{ #category : 'math' }
B5Space >> randomSeed: anInteger [
	"p5js randomSeed(seed)"

	randomSource seed: anInteger
]

{ #category : 'math' }
B5Space >> randomSource [
	"The B5RandomSource of the space (uniform by default)"

	^ randomSource
]

{ #category : 'math' }
B5Space >> randomSource: aB5RandomSource [

	randomSource := aB5RandomSource
]

{ #category : 'steps - interactions' }
B5Space >> requestFocus [ 

self root requestFocus
]

{ #category : 'accessing' }
B5Space >> style [
	"The B5Style of the space: its color mode"

	^ style
]
