"
Multiply by a 2D affine matrix, p5js applyMatrix(a, b, c, d, e, f). Pattern: Command (concrete command of B5Transformation).

As in p5js, a point (x, y) becomes (a*x + c*y + e, b*x + d*y + f). a and d scale, b and c shear, e and f translate.

Usage: B5ApplyMatrix a: 1 b: 0 c: 0.5 d: 1 e: 0 f: 0
"
Class {
	#name : 'B5ApplyMatrix',
	#superclass : 'B5Transformation',
	#instVars : [
		'a',
		'b',
		'c',
		'd',
		'e',
		'f'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'instance creation' }
B5ApplyMatrix class >> a: a b: b c: c d: d e: e f: f [

	^ self new setA: a b: b c: c d: d e: e f: f
]

{ #category : 'comparing' }
B5ApplyMatrix >> = anObject [

	^ self class == anObject class and: [ self values = anObject values ]
]

{ #category : 'applying' }
B5ApplyMatrix >> applyTo: aBlTransformationBuilder [

	aBlTransformationBuilder matrix: self asBlMatrix
]

{ #category : 'converting' }
B5ApplyMatrix >> asBlMatrix [
	"The Bloc matrix: sx and sy scale, shx and shy shear, x and y translate"

	^ BlMatrix2D new
		  sx: a;
		  shy: b;
		  shx: c;
		  sy: d;
		  x: e;
		  y: f;
		  yourself
]

{ #category : 'comparing' }
B5ApplyMatrix >> hash [

	^ self values hash
]

{ #category : 'initialization' }
B5ApplyMatrix >> setA: aNumber b: bNumber c: cNumber d: dNumber e: eNumber f: fNumber [

	a := aNumber.
	b := bNumber.
	c := cNumber.
	d := dNumber.
	e := eNumber.
	f := fNumber
]

{ #category : 'accessing' }
B5ApplyMatrix >> values [

	^ { a. b. c. d. e. f }
]
