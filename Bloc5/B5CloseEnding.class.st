"
I join the last point of the path to the first, p5js endShape(CLOSE). Concrete strategy of B5ShapeEnding.
"
Class {
	#name : 'B5CloseEnding',
	#superclass : 'B5ShapeEnding',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5CloseEnding >> endingName [

	^ #close
]

{ #category : 'applying' }
B5CloseEnding >> finish: aSubpath [

	^ aSubpath closed
]
