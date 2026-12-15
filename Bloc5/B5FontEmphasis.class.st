"
I am the abstract Strategy that says how heavy and how slanted the glyphs of a font are, a la p5js **textStyle()**.

Pattern: **Strategy**. One subclass per p5 constant. A B5Font owns one emphasis and asks it to configure the Bloc text, so no code tests which emphasis is selected. B5FontEmphasis class>>named: is a small **Factory Method** that finds the subclass answering to a symbol.

p5js mapping:
- #normal -> B5NormalEmphasis (p5js NORMAL)
- #italic -> B5ItalicEmphasis (p5js ITALIC)
- #bold -> B5BoldEmphasis (p5js BOLD)
- #boldItalic -> B5BoldItalicEmphasis (p5js BOLDITALIC)

Usage:
```
B5FontEmphasis bold.
#italic asB5FontEmphasis.
B5Text new textStyle: #boldItalic.
```
"
Class {
	#name : 'B5FontEmphasis',
	#superclass : 'Object',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5FontEmphasis class >> bold [
	"p5js textStyle(BOLD)"

	^ B5BoldEmphasis new
]

{ #category : 'instance creation' }
B5FontEmphasis class >> boldItalic [
	"p5js textStyle(BOLDITALIC)"

	^ B5BoldItalicEmphasis new
]

{ #category : 'instance creation' }
B5FontEmphasis class >> italic [
	"p5js textStyle(ITALIC)"

	^ B5ItalicEmphasis new
]

{ #category : 'instance creation' }
B5FontEmphasis class >> named: aSymbol [
	"Factory Method: answer the emphasis whose emphasisName is aSymbol (#normal, #italic, #bold, #boldItalic)"

	^ (self subclasses detect: [ :each | each new emphasisName == aSymbol ] ifNone: [ self error: 'Unknown font emphasis: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5FontEmphasis class >> normal [
	"p5js textStyle(NORMAL)"

	^ B5NormalEmphasis new
]

{ #category : 'comparing' }
B5FontEmphasis >> = anObject [

	^ self class == anObject class
]

{ #category : 'applying' }
B5FontEmphasis >> applyTo: aBlText [
	"Configure the Bloc text with my weight and slant"

	self subclassResponsibility
]

{ #category : 'converting' }
B5FontEmphasis >> asB5FontEmphasis [
	"Double dispatch with Symbol>>asB5FontEmphasis, so textStyle: accepts both without type tests"

	^ self
]

{ #category : 'accessing' }
B5FontEmphasis >> emphasisName [
	"The p5js-like name of this emphasis as a symbol"

	^ self subclassResponsibility
]

{ #category : 'comparing' }
B5FontEmphasis >> hash [

	^ self class hash
]
