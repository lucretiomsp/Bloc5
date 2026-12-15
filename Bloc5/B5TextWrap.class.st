"
I am the abstract Strategy that breaks a string into lines that fit a width, a la p5js **textWrap()**.

Pattern: **Strategy** with a **Template Method**. linesOf:font:maxWidth: fixes the steps: split the string at its line breaks, then fill each paragraph line by line, greedily, with the pieces (tokens) the subclass cuts. Only tokensOf: changes between B5WordWrap and B5CharWrap. A paragraph that has no piece that fits (a word wider than the box) is kept as it is, as p5js does. B5TextWrap class>>named: is a **Factory Method**.

p5js mapping: WORD -> B5WordWrap (the default), CHAR -> B5CharWrap. Wrapping only happens when the text has a maxWidth (p5js text(str, x, y, maxWidth)); the maxWidth of a text with no box is infinity.

Usage:
```
B5TextWrap word linesOf: 'one two three' font: B5Font new maxWidth: 60.
B5Text new text: 'a long text'; textWrap: #char; maxWidth: 100.
```
"
Class {
	#name : 'B5TextWrap',
	#superclass : 'Object',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5TextWrap class >> char [
	"p5js textWrap(CHAR)"

	^ B5CharWrap new
]

{ #category : 'instance creation' }
B5TextWrap class >> named: aSymbol [
	"Factory Method: answer the wrap whose wrapName is aSymbol (#word, #char)"

	^ (self subclasses detect: [ :each | each new wrapName == aSymbol ] ifNone: [ self error: 'Unknown text wrap: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5TextWrap class >> word [
	"p5js textWrap(WORD)"

	^ B5WordWrap new
]

{ #category : 'comparing' }
B5TextWrap >> = anObject [

	^ self class == anObject class
]

{ #category : 'converting' }
B5TextWrap >> asB5TextWrap [
	"Double dispatch with Symbol>>asB5TextWrap"

	^ self
]

{ #category : 'comparing' }
B5TextWrap >> hash [

	^ self class hash
]

{ #category : 'wrapping' }
B5TextWrap >> linesOf: aString font: aB5Font maxWidth: aNumber [
	"Answer the strings, one per line, of aString broken at its line breaks and so that none is wider than aNumber in aB5Font (when it can be)"

	^ (self paragraphsOf: aString) flatCollect: [ :each | self wrap: each font: aB5Font maxWidth: aNumber ]
]

{ #category : 'private' }
B5TextWrap >> paragraphsOf: aString [
	"The parts of aString between its line breaks. An empty string is one empty paragraph"

	^ aString isEmpty
		  ifTrue: [ #( '' ) ]
		  ifFalse: [ aString lines ]
]

{ #category : 'private' }
B5TextWrap >> tokensOf: aParagraph [
	"Hook: the pieces of aParagraph that are never cut, each one with the spaces that follow it"

	^ self subclassResponsibility
]

{ #category : 'private' }
B5TextWrap >> wrap: aParagraph font: aB5Font maxWidth: aNumber [
	"Fill lines greedily: a piece goes to the current line while the line still fits, else it starts the next line. The first piece of a line always stays, so no piece is lost"

	| lines current |
	aNumber isInfinite ifTrue: [ ^ { aParagraph } ].
	lines := OrderedCollection new.
	current := ''.
	(self tokensOf: aParagraph) do: [ :token |
		| candidate |
		candidate := current , token.
		(current isEmpty or: [ (aB5Font widthOf: candidate trimRight) <= aNumber ])
			ifTrue: [ current := candidate ]
			ifFalse: [
				lines add: current trimRight.
				current := token ] ].
	lines add: current trimRight.
	^ lines
]

{ #category : 'accessing' }
B5TextWrap >> wrapName [
	"The p5js-like name of this wrap as a symbol"

	^ self subclassResponsibility
]
