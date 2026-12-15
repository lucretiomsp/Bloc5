"
I leave the path open, p5js endShape(). Concrete strategy of B5ShapeEnding.
"
Class {
	#name : 'B5OpenEnding',
	#superclass : 'B5ShapeEnding',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5OpenEnding >> endingName [

	^ #open
]

{ #category : 'applying' }
B5OpenEnding >> finish: aSubpath [

	^ aSubpath
]
