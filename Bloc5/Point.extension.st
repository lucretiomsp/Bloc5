Extension { #name : 'Point' }

{ #category : '*Bloc5' }
Point >> isHitAt: aClickPosition [

	^ self isHitAt: aClickPosition tolerance: 5
]

{ #category : '*Bloc5' }
Point >> isHitAt: aClickPosition tolerance: aNumber [
    | delta |
    delta := aClickPosition - self.
    ^ (delta dotProduct: delta) <= (aNumber * aNumber)
]

{ #category : '*Bloc5' }
Point >> asB5Vector [
	"p5js createVector(x, y)"

	^ B5Vector x: x y: y
]
