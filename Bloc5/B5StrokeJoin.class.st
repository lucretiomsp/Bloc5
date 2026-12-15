"
I am the abstract Strategy for the corner shape of a stroked path, a la p5js **strokeJoin()**.

Pattern: **Strategy**. One subclass per p5 constant (MITER, ROUND, BEVEL). A shape owns one join object in its B5Style and asks it to configure the Bloc border builder, so no code tests which join is selected. B5StrokeJoin class>>named: is a small **Factory Method** that finds the subclass answering to a symbol.

p5js mapping:
- MITER -> B5MiterJoin (the default)
- ROUND -> B5RoundJoin
- BEVEL -> B5BevelJoin

Usage:
```
B5Rect new strokeWeight: 8; stroke: Color red; strokeJoin: B5StrokeJoin round.
B5Rect new strokeWeight: 8; stroke: Color red; strokeJoin: #bevel.
```
"
Class {
	#name : 'B5StrokeJoin',
	#superclass : 'Object',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'instance creation' }
B5StrokeJoin class >> bevel [
	"p5js strokeJoin(BEVEL)"

	^ B5BevelJoin new
]

{ #category : 'instance creation' }
B5StrokeJoin class >> miter [
	"p5js strokeJoin(MITER)"

	^ B5MiterJoin new
]

{ #category : 'instance creation' }
B5StrokeJoin class >> named: aSymbol [
	"Factory Method: answer the join whose joinName is aSymbol (#miter, #round, #bevel)"

	^ (self subclasses detect: [ :each | each new joinName == aSymbol ] ifNone: [ self error: 'Unknown stroke join: ' , aSymbol printString ]) new
]

{ #category : 'instance creation' }
B5StrokeJoin class >> round [
	"p5js strokeJoin(ROUND)"

	^ B5RoundJoin new
]

{ #category : 'comparing' }
B5StrokeJoin >> = anObject [

	^ self class == anObject class
]

{ #category : 'applying' }
B5StrokeJoin >> applyTo: aBlBorderBuilder [
	"Configure the Bloc border builder with my join"

	self subclassResponsibility
]

{ #category : 'converting' }
B5StrokeJoin >> asB5StrokeJoin [
	"Double dispatch with Symbol>>asB5StrokeJoin, so strokeJoin: accepts both without type tests"

	^ self
]

{ #category : 'comparing' }
B5StrokeJoin >> hash [

	^ self class hash
]

{ #category : 'accessing' }
B5StrokeJoin >> joinName [
	"The p5js-like name of this join as a symbol"

	^ self subclassResponsibility
]
