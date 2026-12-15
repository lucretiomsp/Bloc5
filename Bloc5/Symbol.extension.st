Extension { #name : 'Symbol' }

{ #category : '*Bloc5' }
Symbol >> asB5StrokeCap [
	"Answer the B5StrokeCap named by me (#round, #square, #project)"

	^ B5StrokeCap named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5StrokeJoin [
	"Answer the B5StrokeJoin named by me (#miter, #round, #bevel)"

	^ B5StrokeJoin named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5ShapeEnding [
	"Answer the B5ShapeEnding named by me (#open, #close)"

	^ B5ShapeEnding named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5ShapeKind [
	"Answer the B5ShapeKind named by me (#path, #points, #lines, #triangles, #triangleFan, #triangleStrip, #quads, #quadStrip)"

	^ B5ShapeKind named: self
]
