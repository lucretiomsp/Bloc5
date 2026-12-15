"
I am the baseline alignment, p5js textAlign(x, BASELINE): the anchor point is the baseline of the first line, where the glyphs sit. Pattern: Strategy (concrete strategy of B5VerticalAlign).
"
Class {
	#name : 'B5BaselineAlign',
	#superclass : 'B5VerticalAlign',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5BaselineAlign >> alignName [

	^ #baseline
]

{ #category : 'positioning' }
B5BaselineAlign >> anchorOffsetIn: aB5TextLayout [

	^ aB5TextLayout font ascent negated
]
