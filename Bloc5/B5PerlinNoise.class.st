"
I am the B5NoiseSource that makes the same kind of noise as p5js: a table of random values, read with cosine interpolation and summed over several octaves.

Pattern: Strategy (concrete strategy of B5NoiseSource).

p5js mapping:
  noise(x, y, z)            -> valueAtX:y:z:
  noiseSeed(n)              -> seed: n
  noiseDetail(lod, falloff) -> octaves: lod falloff: falloff (defaults 4 and 0.5)

Deviation from p5js: the table is filled with a Pharo Random, so the numbers for a given seed are not those of p5js.
"
Class {
	#name : 'B5PerlinNoise',
	#superclass : 'B5NoiseSource',
	#instVars : [
		'table',
		'octaves',
		'falloff'
	],
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'constants' }
B5PerlinNoise class >> tableSize [
	"p5js PERLIN_SIZE + 1"

	^ 4096
]

{ #category : 'private' }
B5PerlinNoise >> cosineWeight: aNumber [
	"p5js scaled_cosine: an ease-in ease-out version of aNumber, between 0 and 1"

	^ 0.5 * (1 - (aNumber * Float pi) cos)
]

{ #category : 'accessing' }
B5PerlinNoise >> falloff [

	^ falloff
]

{ #category : 'initialization' }
B5PerlinNoise >> fillTableWith: aRandom [

	table := (1 to: self class tableSize) collect: [ :each | aRandom next ]
]

{ #category : 'initialization' }
B5PerlinNoise >> initialize [

	super initialize.
	octaves := 4.
	falloff := 0.5.
	self fillTableWith: Random new
]

{ #category : 'accessing' }
B5PerlinNoise >> octaves [

	^ octaves
]

{ #category : 'accessing' }
B5PerlinNoise >> octaves: anInteger falloff: aNumber [
	"p5js noiseDetail(lod, falloff)"

	anInteger < 1 ifTrue: [ ^ self error: 'There must be at least one octave' ].
	octaves := anInteger.
	falloff := aNumber
]

{ #category : 'accessing' }
B5PerlinNoise >> seed: anInteger [

	self fillTableWith: (Random seed: anInteger)
]

{ #category : 'private' }
B5PerlinNoise >> tableAt: anInteger [
	"The table is read in a circle: the index wraps"

	^ table at: (anInteger bitAnd: self class tableSize - 1) + 1
]

{ #category : 'private' }
B5PerlinNoise >> valueAtCell: cellIndex fractionX: xf y: yf z: zf [
	"One octave: the 8 table values around the point, mixed along x, then y, then z.
	 cellIndex packs the integer parts of x, y and z (y at bit 4, z at bit 8), like p5js"

	| rx ry near far |
	rx := self cosineWeight: xf.
	ry := self cosineWeight: yf.
	near := self valueAtPlane: cellIndex weightX: rx weightY: ry.
	far := self valueAtPlane: cellIndex + 256 weightX: rx weightY: ry.
	^ near + ((self cosineWeight: zf) * (far - near))
]

{ #category : 'private' }
B5PerlinNoise >> valueAtPlane: cellIndex weightX: rx weightY: ry [
	"The 4 table values of one z plane, mixed along x then y"

	| bottomLeft bottomRight topLeft topRight bottom top |
	bottomLeft := self tableAt: cellIndex.
	bottomRight := self tableAt: cellIndex + 1.
	topLeft := self tableAt: cellIndex + 16.
	topRight := self tableAt: cellIndex + 17.
	bottom := bottomLeft + (rx * (bottomRight - bottomLeft)).
	top := topLeft + (rx * (topRight - topLeft)).
	^ bottom + (ry * (top - bottom))
]

{ #category : 'accessing' }
B5PerlinNoise >> valueAtX: xNumber y: yNumber z: zNumber [

	| xi yi zi xf yf zf total amplitude |
	xi := xNumber abs floor.
	yi := yNumber abs floor.
	zi := zNumber abs floor.
	xf := xNumber abs - xi.
	yf := yNumber abs - yi.
	zf := zNumber abs - zi.
	total := 0.
	amplitude := 0.5.
	octaves timesRepeat: [
		total := total + (amplitude * (self
			          valueAtCell: xi + (yi bitShift: 4) + (zi bitShift: 8)
			          fractionX: xf
			          y: yf
			          z: zf)).
		amplitude := amplitude * falloff.
		xi := xi bitShift: 1.
		xf := xf * 2.
		yi := yi bitShift: 1.
		yf := yf * 2.
		zi := zi bitShift: 1.
		zf := zf * 2.
		xf >= 1 ifTrue: [ xi := xi + 1. xf := xf - 1 ].
		yf >= 1 ifTrue: [ yi := yi + 1. yf := yf - 1 ].
		zf >= 1 ifTrue: [ zi := zi + 1. zf := zf - 1 ] ].
	^ total
]
