"
Tests of B5TextLayout, B5TextLine, the wrap strategies and the alignment strategies (Phase 5). They use B5FixedWidthFont (10 per character, ascent 8), so the numbers do not depend on the machine.
"
Class {
	#name : 'B5TextLayoutTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5TextLayoutTests >> layoutOf: aString [

	^ self layoutOf: aString style: self style maxWidth: Float infinity maxHeight: Float infinity
]

{ #category : 'private' }
B5TextLayoutTests >> layoutOf: aString style: aStyle maxWidth: aWidth maxHeight: aHeight [

	^ B5TextLayout of: aString style: aStyle maxWidth: aWidth maxHeight: aHeight
]

{ #category : 'private' }
B5TextLayoutTests >> stringsOf: aLayout [

	^ aLayout lines collect: #string
]

{ #category : 'private' }
B5TextLayoutTests >> style [
	"Leading 20, characters 10 wide"

	^ B5TextStyle new
		  font: B5FixedWidthFont new;
		  yourself
]

{ #category : 'tests - align' }
B5TextLayoutTests >> testAnchorOffsetOfEveryAlignment [
	| style |
	style := self style.
	self assert: (self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity) anchorOffset equals: 0 @ 0.
	style align: #center vertical: #center.
	self assert: (self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity) anchorOffset equals: -20 @ -20.
	style align: #right vertical: #bottom.
	self assert: (self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity) anchorOffset equals: -40 @ -40.
	style align: #left vertical: #baseline.
	self assert: (self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity) anchorOffset equals: 0 @ -8
]

{ #category : 'tests - wrap' }
B5TextLayoutTests >> testBoxAsWideAsTheMaxWidth [
	| layout |
	layout := self layoutOf: 'one two three' style: self style maxWidth: 80 maxHeight: Float infinity.
	self assert: layout width equals: 80.
	self assert: (self stringsOf: layout) equals: #( 'one two' 'three' )
]

{ #category : 'tests - wrap' }
B5TextLayoutTests >> testCharWrapBreaksInsideWords [
	| style layout |
	style := self style.
	style wrap: #char.
	layout := self layoutOf: 'abcdef' style: style maxWidth: 25 maxHeight: Float infinity.
	self assert: (self stringsOf: layout) equals: #( 'ab' 'cd' 'ef' )
]

{ #category : 'tests' }
B5TextLayoutTests >> testEmptyStringIsOneEmptyLine [
	| layout |
	layout := self layoutOf: ''.
	self assert: (self stringsOf: layout) equals: #( '' ).
	self assert: layout width equals: 0.
	self assert: layout height equals: 20
]

{ #category : 'tests' }
B5TextLayoutTests >> testLineBreaksMakeLines [
	| layout |
	layout := self layoutOf: 'ab' , String lf , String lf , 'abcd'.
	self assert: (self stringsOf: layout) equals: #( 'ab' '' 'abcd' ).
	self assert: layout width equals: 40.
	self assert: layout height equals: 60.
	self assert: layout extent equals: 40 @ 60
]

{ #category : 'tests' }
B5TextLayoutTests >> testLinesStartOneLeadingBelowTheOther [
	| layout |
	layout := self layoutOf: 'ab' , String lf , 'abcd'.
	self assert: (layout lines collect: #origin) equals: { 0 @ 0. 0 @ 20 }.
	self assert: (layout lines collect: #width) equals: #( 20 40 )
]

{ #category : 'tests - align' }
B5TextLayoutTests >> testLinesStartWhereTheHorizontalAlignmentSays [
	| style layout |
	style := self style.
	style horizontalAlign: #center.
	layout := self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity.
	self assert: (layout lines collect: #origin) equals: { 10 @ 0. 0 @ 20 }.
	style horizontalAlign: #right.
	layout := self layoutOf: 'ab' , String lf , 'abcd' style: style maxWidth: Float infinity maxHeight: Float infinity.
	self assert: (layout lines collect: #origin) equals: { 20 @ 0. 0 @ 20 }
]

{ #category : 'tests - wrap' }
B5TextLayoutTests >> testMaxHeightKeepsTheLinesThatFit [
	| layout |
	layout := self layoutOf: 'a b c d' style: self style maxWidth: 10 maxHeight: 45.
	self assert: (self stringsOf: layout) equals: #( 'a' 'b' ).
	self assert: layout height equals: 40.
	layout := self layoutOf: 'a b c d' style: self style maxWidth: 10 maxHeight: 5.
	self assert: (self stringsOf: layout) equals: #( 'a' )
]

{ #category : 'tests - wrap' }
B5TextLayoutTests >> testNoBoxNoWrap [
	| layout |
	layout := self layoutOf: 'one two three four'.
	self assert: (self stringsOf: layout) equals: #( 'one two three four' )
]

{ #category : 'tests' }
B5TextLayoutTests >> testTextLineIsAValue [
	| line |
	line := B5TextLine string: 'ab' width: 20.
	self assert: line origin equals: 0 @ 0.
	self assert: (line at: 5 @ 6) origin equals: 5 @ 6.
	self assert: line origin equals: 0 @ 0.
	self assert: (line at: 1 @ 1) equals: (line at: 1 @ 1)
]

{ #category : 'tests - wrap' }
B5TextLayoutTests >> testWordLongerThanTheBoxStaysWhole [
	| layout |
	layout := self layoutOf: 'abcdefgh ij' style: self style maxWidth: 30 maxHeight: Float infinity.
	self assert: (self stringsOf: layout) equals: #( 'abcdefgh' 'ij' )
]
