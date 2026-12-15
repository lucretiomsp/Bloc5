"
I am the BOLD emphasis, p5js textStyle(). Pattern: Strategy (concrete strategy of B5FontEmphasis).
"
Class {
	#name : 'B5BoldEmphasis',
	#superclass : 'B5FontEmphasis',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'applying' }
B5BoldEmphasis >> applyTo: aBlText [

	aBlText bold
]

{ #category : 'accessing' }
B5BoldEmphasis >> emphasisName [

	^ #bold
]
