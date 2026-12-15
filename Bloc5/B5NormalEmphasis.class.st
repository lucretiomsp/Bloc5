"
I am the normal emphasis, p5js textStyle(NORMAL). Pattern: Strategy (concrete strategy of B5FontEmphasis).
"
Class {
	#name : 'B5NormalEmphasis',
	#superclass : 'B5FontEmphasis',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'applying' }
B5NormalEmphasis >> applyTo: aBlText [

	"Nothing to do: a Bloc text is upright and regular until it is told otherwise"
	^ aBlText
]

{ #category : 'accessing' }
B5NormalEmphasis >> emphasisName [

	^ #normal
]
