"
Examples of Phase 4: random, noise and vectors (B5RandomSource, B5NoiseSource, B5Vector). Each method opens a B5Space.
"
Class {
	#name : 'B5MathExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5MathExamples >> exampleGaussianCloud [
	"Dots around the center: the closer to it, the more of them (randomGaussian)"

	<script: 'self new exampleGaussianCloud'>
	| space xSource ySource |
	space := B5Space new.
	xSource := B5RandomSource gaussianMean: 300 deviation: 60.
	ySource := B5RandomSource gaussianMean: 300 deviation: 60.
	400 timesRepeat: [
		space addChild: (B5Circle new
				 diameter: 6;
				 noStroke;
				 fill: (Color blue alpha: 0.4);
				 position: xSource next @ ySource next;
				 yourself) ].
	space show
]

{ #category : 'examples' }
B5MathExamples >> exampleNoiseCurve [
	"A smooth random line (noise), above a jagged one (random): the same number of points"

	<script: 'self new exampleNoiseCurve'>
	| space noise random smooth jagged |
	space := B5Space new.
	noise := B5NoiseSource perlin seed: 7; yourself.
	random := B5RandomSource uniformSeed: 7.
	smooth := B5ShapeBuilder new.
	jagged := B5ShapeBuilder new.
	smooth beginShape.
	jagged beginShape.
	0 to: 100 do: [ :i |
		smooth vertex: (i * 6) @ (50 + ((noise valueAt: i / 20.0) * 200)).
		jagged vertex: (i * 6) @ (350 + (random next * 200)) ].
	space addChild: (smooth endShape stroke: Color blue; yourself).
	space addChild: (jagged endShape stroke: Color red; yourself).
	space show
]

{ #category : 'examples' }
B5MathExamples >> exampleVectors [
	"A velocity vector turned and limited, drawn as lines from the center"

	<script: 'self new exampleVectors'>
	| space center velocity |
	space := B5Space new.
	center := space createVectorX: 300 y: 300.
	velocity := space createVectorX: 150 y: 0.
	0 to: 7 do: [ :i |
		| arrow |
		arrow := (velocity rotate: i * Float pi / 4) limit: 100 + (i * 20).
		space addChild: ((B5Line from: center asPoint to: (center add: arrow) asPoint)
				 stroke: Color black;
				 strokeWeight: 3;
				 yourself) ].
	space show
]
