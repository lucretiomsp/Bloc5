"
I am the BOLDITALIC emphasis, p5js textStyle(). Pattern: Strategy (concrete strategy of B5FontEmphasis).
"
Class {
	#name : 'B5BoldItalicEmphasis',
	#superclass : 'B5FontEmphasis',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'applying' }
B5BoldItalicEmphasis >> applyTo: aBlText [

	aBlText
		bold;
		italic
]

{ #category : 'accessing' }
B5BoldItalicEmphasis >> emphasisName [

	^ #boldItalic
]
