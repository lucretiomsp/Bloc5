"
I am the ITALIC emphasis, p5js textStyle(). Pattern: Strategy (concrete strategy of B5FontEmphasis).
"
Class {
	#name : 'B5ItalicEmphasis',
	#superclass : 'B5FontEmphasis',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'applying' }
B5ItalicEmphasis >> applyTo: aBlText [

	aBlText italic
]

{ #category : 'accessing' }
B5ItalicEmphasis >> emphasisName [

	^ #italic
]
