Extension { #name : 'Symbol' }

{ #category : '*Bloc5' }
Symbol >> asB5StrokeJoin [
	"Answer the B5StrokeJoin named by me (#miter, #round, #bevel)"

	^ B5StrokeJoin named: self
]
