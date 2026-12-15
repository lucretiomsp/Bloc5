"
I am the word wrap, p5js textWrap(WORD): a line is only broken between words. Pattern: Strategy (concrete strategy of B5TextWrap).
"
Class {
	#name : 'B5WordWrap',
	#superclass : 'B5TextWrap',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'private' }
B5WordWrap >> tokensOf: aParagraph [
	"Each word with the spaces after it (the first one also with the spaces before it)"

	^ '\s*\S+\s*' asRegex matchesIn: aParagraph
]

{ #category : 'accessing' }
B5WordWrap >> wrapName [

	^ #word
]
