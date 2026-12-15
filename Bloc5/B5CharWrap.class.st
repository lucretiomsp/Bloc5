"
I am the character wrap, p5js textWrap(CHAR): a line is broken wherever the next character does not fit, even inside a word. Pattern: Strategy (concrete strategy of B5TextWrap).
"
Class {
	#name : 'B5CharWrap',
	#superclass : 'B5TextWrap',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'private' }
B5CharWrap >> tokensOf: aParagraph [
	"Each character is a piece"

	^ aParagraph asArray collect: [ :each | String with: each ]
]

{ #category : 'accessing' }
B5CharWrap >> wrapName [

	^ #char
]
