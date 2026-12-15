"
I am one line of a B5TextLayout: the string, how wide it is and where it starts inside the block of text.

Pattern: **Value object**. I am immutable: at: answers a line like me that starts elsewhere. B5Text turns each of me into a Bloc text element.

Usage:
```
(B5TextLine string: 'Hello' width: 44) at: 10 @ 20.
```
"
Class {
	#name : 'B5TextLine',
	#superclass : 'Object',
	#instVars : [
		'string',
		'width',
		'origin'
	],
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'instance creation' }
B5TextLine class >> string: aString width: aNumber [
	"A line that starts at the top left of its block"

	^ self new setString: aString width: aNumber origin: 0 @ 0
]

{ #category : 'comparing' }
B5TextLine >> = anObject [

	^ self class == anObject class and: [
		  string = anObject string and: [
			  width = anObject width and: [ origin = anObject origin ] ] ]
]

{ #category : 'copying' }
B5TextLine >> at: aPoint [
	"A line like me that starts at aPoint inside its block"

	^ self class new setString: string width: width origin: aPoint
]

{ #category : 'comparing' }
B5TextLine >> hash [

	^ string hash bitXor: origin hash
]

{ #category : 'accessing' }
B5TextLine >> origin [
	"Where I start inside the block of text"

	^ origin
]

{ #category : 'printing' }
B5TextLine >> printOn: aStream [

	aStream
		nextPutAll: 'B5TextLine(';
		print: string;
		nextPutAll: ' at ';
		print: origin;
		nextPut: $)
]

{ #category : 'initialization' }
B5TextLine >> setString: aString width: aNumber origin: aPoint [

	string := aString.
	width := aNumber.
	origin := aPoint
]

{ #category : 'accessing' }
B5TextLine >> string [

	^ string
]

{ #category : 'accessing' }
B5TextLine >> width [
	"How wide the string is in the font of the text"

	^ width
]
