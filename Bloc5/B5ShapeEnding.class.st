"
I am the abstract Strategy for how endShape finishes a path, a la p5js **endShape(CLOSE)**.

Pattern: **Strategy**, one subclass per p5 constant, with the same Factory Method and double dispatch as B5StrokeCap: named: finds the subclass of a symbol and Symbol>>asB5ShapeEnding lets endShape: take a symbol or an object without type tests.

- #open -> B5OpenEnding: the path is left as it is (the default of endShape)
- #close -> B5CloseEnding: the last point is joined to the first
"
Class {
	#name : 'B5ShapeEnding',
	#superclass : 'Object',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5ShapeEnding class >> close [

	^ B5CloseEnding new
]

{ #category : 'instance creation' }
B5ShapeEnding class >> named: aSymbol [
	"Factory Method: answer the ending whose endingName is aSymbol (#open, #close)"

	^ (self subclasses detect: [ :each | each new endingName == aSymbol ] ifNone: [ self error: 'Unknown shape ending: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5ShapeEnding class >> open [

	^ B5OpenEnding new
]

{ #category : 'comparing' }
B5ShapeEnding >> = anObject [

	^ self class == anObject class
]

{ #category : 'converting' }
B5ShapeEnding >> asB5ShapeEnding [

	^ self
]

{ #category : 'accessing' }
B5ShapeEnding >> endingName [

	^ self subclassResponsibility
]

{ #category : 'applying' }
B5ShapeEnding >> finish: aSubpath [
	"The B5Subpath that aSubpath becomes at the end of the shape"

	^ self subclassResponsibility
]

{ #category : 'comparing' }
B5ShapeEnding >> hash [

	^ self class hash
]
