"
I am the abstract Strategy of a source of random numbers, a la p5js **random()**, **randomSeed()** and **randomGaussian()**.

Pattern: **Strategy**. Each subclass is one distribution: B5UniformRandom (random) and B5GaussianRandom (randomGaussian). I am a plain collaborator, not a Singleton and not global state: create one and pass it, or use the one a B5Space owns (B5Space>>randomSource). A later sketch can own one in the same way.

I only fix the protocol: next (the next value of my distribution) and seed: (p5js randomSeed, so the same seed gives the same values).

Usage:
```
| source |
source := B5RandomSource uniformSeed: 42.
source nextFrom: 10 to: 20.
(B5RandomSource gaussianMean: 100 deviation: 15) next.
```
"
Class {
	#name : 'B5RandomSource',
	#superclass : 'Object',
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'instance creation' }
B5RandomSource class >> gaussian [
	"p5js randomGaussian(): mean 0, standard deviation 1"

	^ self gaussianMean: 0 deviation: 1
]

{ #category : 'instance creation' }
B5RandomSource class >> gaussianMean: aNumber deviation: anotherNumber [
	"p5js randomGaussian(mean, sd)"

	^ B5GaussianRandom mean: aNumber deviation: anotherNumber
]

{ #category : 'instance creation' }
B5RandomSource class >> uniform [
	"p5js random()"

	^ B5UniformRandom new
]

{ #category : 'instance creation' }
B5RandomSource class >> uniformSeed: anInteger [
	"p5js randomSeed(seed) followed by random()"

	^ B5UniformRandom new
		  seed: anInteger;
		  yourself
]

{ #category : 'accessing' }
B5RandomSource >> next [
	"Answer the next random number of my distribution"

	^ self subclassResponsibility
]

{ #category : 'accessing' }
B5RandomSource >> seed: anInteger [
	"p5js randomSeed(seed): from now on, answer the sequence that this seed always gives"

	^ self subclassResponsibility
]
