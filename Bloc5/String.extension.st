Extension { #name : 'String' }

{ #category : '*Bloc5' }
String >> asB5Font [
	"Answer a regular B5Font of the family I name, in the default size"

	^ B5Font family: self
]

{ #category : '*Bloc5' }
String >> asB5FontIn: aB5Font [
	"Answer aB5Font with me as its family: p5js textFont(name) keeps the size and the emphasis"

	^ aB5Font withFamily: self
]
