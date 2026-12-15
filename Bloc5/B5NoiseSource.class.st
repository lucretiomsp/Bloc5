"
I am the abstract Strategy of a source of smooth noise, a la p5js **noise()** and **noiseSeed()**.

Pattern: **Strategy**, with a **Template Method**: valueAt:, valueAtX:y: and valueAtX:y:z: all end in valueAtX:y:z:, which the subclass defines. The only concrete subclass is B5PerlinNoise. I am a plain collaborator, not a Singleton: create one and pass it, or use the one a B5Space owns (B5Space>>noiseSource).

Noise values are in [0, 1]. Close inputs give close outputs, so walking along the input draws a smooth curve.

Usage:
```
| noise |
noise := B5NoiseSource perlin seed: 7; yourself.
noise valueAt: 0.1.
noise valueAtX: 0.1 y: 0.2.
```
"
Class {
	#name : 'B5NoiseSource',
	#superclass : 'Object',
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'instance creation' }
B5NoiseSource class >> perlin [
	"p5js noise(): Perlin noise with 4 octaves and a falloff of 0.5"

	^ B5PerlinNoise new
]

{ #category : 'accessing' }
B5NoiseSource >> seed: anInteger [
	"p5js noiseSeed(seed): from now on, answer the values that this seed always gives"

	^ self subclassResponsibility
]

{ #category : 'accessing' }
B5NoiseSource >> valueAt: aNumber [
	"p5js noise(x)"

	^ self valueAtX: aNumber y: 0 z: 0
]

{ #category : 'accessing' }
B5NoiseSource >> valueAtX: xNumber y: yNumber [
	"p5js noise(x, y)"

	^ self valueAtX: xNumber y: yNumber z: 0
]

{ #category : 'accessing' }
B5NoiseSource >> valueAtX: xNumber y: yNumber z: zNumber [
	"p5js noise(x, y, z): a Float between 0 and 1"

	^ self subclassResponsibility
]
