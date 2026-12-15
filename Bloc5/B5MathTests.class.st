"
Tests of Phase 4 math: Number helpers, B5RandomSource (uniform, gaussian), B5NoiseSource (Perlin), and the sources of B5Space.
"
Class {
	#name : 'B5MathTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5MathTests >> testChooseAnElement [

	| source |
	source := B5RandomSource uniformSeed: 1.
	20 timesRepeat: [ self assert: (#( 1 2 3 ) includes: (source choose: #( 1 2 3 ))) ].
	self should: [ source choose: #(  ) ] raise: Error
]

{ #category : 'tests' }
B5MathTests >> testConstrain [

	self assert: (15 constrainFrom: 0 to: 10) equals: 10.
	self assert: (-5 constrainFrom: 0 to: 10) equals: 0.
	self assert: (5 constrainFrom: 0 to: 10) equals: 5
]

{ #category : 'tests' }
B5MathTests >> testGaussianHasMeanAndDeviation [

	| source values mean deviation |
	source := B5GaussianRandom mean: 100 deviation: 15.
	source seed: 5.
	values := (1 to: 4000) collect: [ :each | source next ].
	mean := values sum / values size.
	deviation := ((values inject: 0 into: [ :sum :each | sum + (each - mean) squared ]) / values size) sqrt.
	self assert: (mean between: 98 and: 102).
	self assert: (deviation between: 14 and: 16)
]

{ #category : 'tests' }
B5MathTests >> testGaussianSeedRepeats [

	| a b |
	a := B5RandomSource gaussian seed: 9; yourself.
	b := B5RandomSource gaussian seed: 9; yourself.
	self assert: a next equals: b next.
	self assert: a next equals: b next
]

{ #category : 'tests' }
B5MathTests >> testLerp [

	self assert: (10 lerpTo: 20 amount: 0.5) equals: 15.
	self assert: (10 lerpTo: 20 amount: 0) equals: 10.
	self assert: (10 lerpTo: 20 amount: 1) equals: 20.
	self assert: (10 lerpTo: 20 amount: 2) equals: 30
]

{ #category : 'tests' }
B5MathTests >> testNoiseDetailChangesTheValue [

	| noise before |
	noise := B5NoiseSource perlin seed: 4; yourself.
	before := noise valueAt: 0.37.
	noise octaves: 1 falloff: 0.5.
	self deny: (noise valueAt: 0.37) = before.
	self should: [ noise octaves: 0 falloff: 0.5 ] raise: Error
]

{ #category : 'tests' }
B5MathTests >> testNoiseIsSeededAndSmooth [

	| a b previous |
	a := B5NoiseSource perlin seed: 11; yourself.
	b := B5NoiseSource perlin seed: 11; yourself.
	self assert: (a valueAt: 0.3) equals: (b valueAt: 0.3).
	self assert: (a valueAtX: 0.3 y: 0.6) equals: (b valueAtX: 0.3 y: 0.6).
	self assert: (a valueAtX: 0.3 y: 0.6 z: 0.9) equals: (b valueAtX: 0.3 y: 0.6 z: 0.9).
	previous := a valueAt: 0.
	1 to: 200 do: [ :i |
		| value |
		value := a valueAt: i / 100.
		self assert: (value between: 0 and: 1).
		self assert: (value - previous) abs < 0.2.
		previous := value ]
]

{ #category : 'tests' }
B5MathTests >> testNoiseSeedsDiffer [

	| a b |
	a := B5NoiseSource perlin seed: 1; yourself.
	b := B5NoiseSource perlin seed: 2; yourself.
	self deny: (a valueAt: 0.5) = (b valueAt: 0.5)
]

{ #category : 'tests' }
B5MathTests >> testSmoothstep [

	self assert: (-1 smoothstepFrom: 0 to: 10) equals: 0.
	self assert: (11 smoothstepFrom: 0 to: 10) equals: 1.
	self assert: (5 smoothstepFrom: 0 to: 10) closeTo: 0.5.
	self assert: (2.5 smoothstepFrom: 0 to: 10) < 0.25
]

{ #category : 'tests' }
B5MathTests >> testSpaceOwnsTheSources [

	| space first second |
	space := B5Space new.
	self assert: (space randomSource isKindOf: B5UniformRandom).
	self assert: (space noiseSource isKindOf: B5PerlinNoise).
	space randomSeed: 8.
	first := space randomSource next.
	space randomSeed: 8.
	second := space randomSource next.
	self assert: first equals: second.
	space noiseSeed: 8.
	first := space noiseSource valueAt: 0.2.
	space noiseSeed: 8.
	self assert: (space noiseSource valueAt: 0.2) equals: first.
	space noiseDetail: 2 falloff: 0.3.
	self assert: space noiseSource octaves equals: 2.
	space randomSource: B5RandomSource gaussian.
	self assert: (space randomSource isKindOf: B5GaussianRandom)
]

{ #category : 'tests' }
B5MathTests >> testUniformRanges [

	| source |
	source := B5RandomSource uniformSeed: 2.
	100 timesRepeat: [
		self assert: (source next between: 0 and: 1).
		self assert: ((source nextBelow: 10) between: 0 and: 10).
		self assert: ((source nextFrom: -5 to: 5) between: -5 and: 5) ]
]

{ #category : 'tests' }
B5MathTests >> testUniformSeedRepeats [

	| a b |
	a := B5RandomSource uniformSeed: 42.
	b := B5RandomSource uniformSeed: 42.
	self assert: a next equals: b next.
	a seed: 42.
	b seed: 43.
	self deny: a next = b next
]
