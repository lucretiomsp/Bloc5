"
I am the abstract Strategy for the end of an open stroked path, a la p5js **strokeCap()**.

Pattern: **Strategy**. One subclass per p5 constant. An open shape owns one cap object and asks it to configure the Bloc border builder, so no code tests which cap is selected. B5StrokeCap class>>named: is a small **Factory Method** that finds the subclass answering to a symbol.

p5js mapping (the names keep the ones Bloc5 already had):
- #round -> B5RoundCap (p5js ROUND)
- #square -> B5SquareCap (p5js SQUARE, a flat end that stops at the end point; the default of Bloc5)
- #project -> B5ProjectCap (p5js PROJECT, a flat end that extends by half of the stroke weight)

Usage:
```
B5Line new strokeCap: B5StrokeCap round.
B5Line new strokeCap: #project.
```
"
Class {
	#name : 'B5StrokeCap',
	#superclass : 'Object',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'instance creation' }
B5StrokeCap class >> named: aSymbol [
	"Factory Method: answer the cap whose capName is aSymbol (#round, #square, #project)"

	^ (self subclasses detect: [ :each | each new capName == aSymbol ] ifNone: [ self error: 'Unknown stroke cap: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5StrokeCap class >> project [
	"p5js strokeCap(PROJECT)"

	^ B5ProjectCap new
]

{ #category : 'instance creation' }
B5StrokeCap class >> round [
	"p5js strokeCap(ROUND)"

	^ B5RoundCap new
]

{ #category : 'instance creation' }
B5StrokeCap class >> square [
	"p5js strokeCap(SQUARE)"

	^ B5SquareCap new
]

{ #category : 'comparing' }
B5StrokeCap >> = anObject [

	^ self class == anObject class
]

{ #category : 'applying' }
B5StrokeCap >> applyTo: aBlBorderBuilder [
	"Configure the Bloc border builder with my cap"

	self subclassResponsibility
]

{ #category : 'converting' }
B5StrokeCap >> asB5StrokeCap [
	"Double dispatch with Symbol>>asB5StrokeCap, so strokeCap: accepts both without type tests"

	^ self
]

{ #category : 'accessing' }
B5StrokeCap >> capName [
	"The p5js-like name of this cap as a symbol"

	^ self subclassResponsibility
]

{ #category : 'comparing' }
B5StrokeCap >> hash [

	^ self class hash
]
