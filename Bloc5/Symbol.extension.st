Extension { #name : 'Symbol' }

{ #category : '*Bloc5' }
Symbol >> asB5FontEmphasis [
	"Answer the B5FontEmphasis named by me (#normal, #italic, #bold, #boldItalic)"

	^ B5FontEmphasis named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5HorizontalAlign [
	"Answer the B5HorizontalAlign named by me (#left, #center, #right)"

	^ B5HorizontalAlign named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5ImageFilter [
	"Answer the B5ImageFilter named by me (#gray, #invert, #opaque, #threshold, #posterize, #blur, #erode, #dilate), with its default parameter"

	^ B5ImageFilter named: self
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
Symbol >> asB5TextWrap [
	"Answer the B5TextWrap named by me (#word, #char)"

	^ B5TextWrap named: self
]

{ #category : '*Bloc5' }
Symbol >> asB5VerticalAlign [
	"Answer the B5VerticalAlign named by me (#top, #center, #bottom, #baseline)"

	^ B5VerticalAlign named: self
]
