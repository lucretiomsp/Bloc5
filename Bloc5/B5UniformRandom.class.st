"
I am a B5RandomSource that answers uniformly distributed numbers (p5js random()).

Pattern: Strategy (concrete strategy of B5RandomSource). I own a Pharo Random generator, so I can be seeded and then repeat my sequence.

p5js mapping:
  random()          -> next (a Float in [0, 1))
  random(max)       -> nextBelow: max
  random(min, max)  -> nextFrom: min to: max
  random(array)     -> choose: aSequenceableCollection
  randomSeed(n)     -> seed: n
"
Class {
	#name : 'B5UniformRandom',
	#superclass : 'B5RandomSource',
	#instVars : [
		'generator'
	],
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'accessing' }
B5UniformRandom >> choose: aSequenceableCollection [
	"p5js random(array): one element of aSequenceableCollection"

	aSequenceableCollection isEmpty ifTrue: [ ^ self error: 'Cannot choose from an empty collection' ].
	^ aSequenceableCollection at: (self nextBelow: aSequenceableCollection size) floor + 1
]

{ #category : 'initialization' }
B5UniformRandom >> initialize [

	super initialize.
	generator := Random new
]

{ #category : 'accessing' }
B5UniformRandom >> next [
	"A Float, at least 0 and less than 1"

	^ generator next
]

{ #category : 'accessing' }
B5UniformRandom >> nextBelow: aNumber [
	"p5js random(max): a Float, at least 0 and less than aNumber"

	^ self next * aNumber
]

{ #category : 'accessing' }
B5UniformRandom >> nextFrom: lowNumber to: highNumber [
	"p5js random(min, max): a Float, at least lowNumber and less than highNumber"

	^ lowNumber + (self next * (highNumber - lowNumber))
]

{ #category : 'accessing' }
B5UniformRandom >> seed: anInteger [

	generator := Random seed: anInteger
]
