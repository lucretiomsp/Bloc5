"
I am a B5RandomSource that answers normally distributed numbers (p5js randomGaussian(mean, sd)).

Pattern: Strategy (concrete strategy of B5RandomSource). I do not generate bits myself: I turn the values of a B5UniformRandom into a bell curve (Box-Muller transform). Seeding me seeds that uniform source.

Usage:
```
(B5GaussianRandom mean: 100 deviation: 15) next.
```
"
Class {
	#name : 'B5GaussianRandom',
	#superclass : 'B5RandomSource',
	#instVars : [
		'uniform',
		'mean',
		'deviation'
	],
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'instance creation' }
B5GaussianRandom class >> mean: aNumber deviation: anotherNumber [

	^ self new
		  setMean: aNumber deviation: anotherNumber;
		  yourself
]

{ #category : 'instance creation' }
B5GaussianRandom class >> mean: aNumber deviation: anotherNumber uniform: aB5UniformRandom [
	"I draw from aB5UniformRandom, so several sources can share one sequence"

	^ (self mean: aNumber deviation: anotherNumber)
		  setUniform: aB5UniformRandom;
		  yourself
]

{ #category : 'accessing' }
B5GaussianRandom >> deviation [

	^ deviation
]

{ #category : 'initialization' }
B5GaussianRandom >> initialize [

	super initialize.
	uniform := B5UniformRandom new.
	mean := 0.
	deviation := 1
]

{ #category : 'accessing' }
B5GaussianRandom >> mean [

	^ mean
]

{ #category : 'accessing' }
B5GaussianRandom >> next [
	"Box-Muller transform of two uniform numbers"

	| first second |
	first := 1 - uniform next.
	second := uniform next.
	^ mean + (deviation * (-2 * first ln) sqrt * (Float twoPi * second) cos)
]

{ #category : 'accessing' }
B5GaussianRandom >> seed: anInteger [

	uniform seed: anInteger
]

{ #category : 'initialization' }
B5GaussianRandom >> setMean: aNumber deviation: anotherNumber [

	mean := aNumber.
	deviation := anotherNumber
]

{ #category : 'initialization' }
B5GaussianRandom >> setUniform: aB5UniformRandom [

	uniform := aB5UniformRandom
]
