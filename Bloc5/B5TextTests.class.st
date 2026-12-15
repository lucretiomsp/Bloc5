"
Tests of B5Text (Phase 5): its lines, its style messages, its anchor and what it draws.
"
Class {
	#name : 'B5TextTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5TextTests >> countPixelsOf: aColor in: aForm [

	| value |
	value := aColor pixelValueForDepth: 32.
	^ (0 to: aForm width - 1) inject: 0 into: [ :sum :x |
		  sum + ((0 to: aForm height - 1) count: [ :y | (aForm pixelValueAt: x @ y) = value ]) ]
]

{ #category : 'private' }
B5TextTests >> formShowing: aText [
	"Draw aText on a white host 400 by 300"

	^ (BlElement new
		   extent: 400 @ 300;
		   background: Color white;
		   addChild: aText;
		   yourself) exportAsForm
]

{ #category : 'tests' }
B5TextTests >> testAtSizeMakesABoxThatWraps [
	| text |
	text := self textWith: 'one two three'.
	text at: 20 @ 30 size: 80 @ 200.
	self assert: text maxWidth equals: 80.
	self assert: text maxHeight equals: 200.
	self assert: text children size equals: 2.
	self assert: text anchor equals: 20 @ 30.
	self assert: text textWidth equals: 80
]

{ #category : 'tests' }
B5TextTests >> testBoldAndItalic [
	| text |
	text := B5Text new.
	text textStyle: #bold.
	self assert: text fontEmphasis equals: B5FontEmphasis bold.
	text textStyle: B5FontEmphasis boldItalic.
	self assert: text fontEmphasis equals: B5FontEmphasis boldItalic
]

{ #category : 'tests' }
B5TextTests >> testCenterAlignedTextIsCenteredOnItsAnchor [
	| text |
	text := self textWith: 'abcd'.
	text textAlign: #center vertical: #center.
	text position: 100 @ 100.
	self assert: text anchor equals: 100 @ 100.
	self assert: text textBounds origin equals: 80 @ 90.
	self assert: text textBounds center equals: 100 @ 100
]

{ #category : 'tests' }
B5TextTests >> testChangingTheTextRebuildsTheLines [
	| text |
	text := self textWith: 'one'.
	self assert: text children size equals: 1.
	text text: 'one' , String lf , 'two' , String lf , 'three'.
	self assert: text children size equals: 3.
	text text: ''.
	self assert: text children size equals: 1
]

{ #category : 'tests' }
B5TextTests >> testDefaults [
	| text |
	text := B5Text new.
	self assert: text text equals: ''.
	self assert: text textSize equals: 16.
	self assert: text fontName equals: 'Helvetica'.
	self assert: text fill equals: Color black.
	self assert: text anchor equals: 0 @ 0.
	self assert: (text isKindOf: B5Shape)
]

{ #category : 'tests' }
B5TextTests >> testFactoryKnowsText [

	self assert: (B5ShapeFactory named: #text) class equals: B5Text.
	self assert: (B5ShapeFactory kinds includes: #text)
]

{ #category : 'tests' }
B5TextTests >> testFillColorsTheGlyphs [
	| text form |
	text := B5Text string: 'HHHH' at: 20 @ 30.
	text
		textSize: 60;
		fill: Color red.
	form := self formShowing: text.
	self assert: (self countPixelsOf: Color red in: form) > 100.
	self assert: (self countPixelsOf: Color black in: form) equals: 0
]

{ #category : 'tests' }
B5TextTests >> testNoFillDrawsNothing [
	| text form |
	text := B5Text string: 'HHHH' at: 20 @ 30.
	text
		textSize: 60;
		noFill.
	form := self formShowing: text.
	self assert: (self countPixelsOf: Color black in: form) equals: 0.
	self assert: text fill equals: Color transparent
]

{ #category : 'tests' }
B5TextTests >> testOldSelectorsStillWork [
	| text |
	text := B5Text new.
	text
		fontSize: 30;
		fontName: 'Courier'.
	self assert: text fontSize equals: 30.
	self assert: text textSize equals: 30.
	self assert: text fontName equals: 'Courier'.
	self assert: text textFont family equals: 'Courier'
]

{ #category : 'tests' }
B5TextTests >> testPositionIsTheTopLeftCornerByDefault [
	| text |
	text := B5Text string: 'Hello' at: 40 @ 50.
	self assert: text textBounds origin equals: 40 @ 50.
	text positionX: 70.
	self assert: text textBounds origin equals: 70 @ 50.
	text positionY: 10.
	self assert: text textBounds origin equals: 70 @ 10
]

{ #category : 'tests' }
B5TextTests >> testPositionXAndYKeepTheAnchorOfAlignedText [
	| text |
	text := self textWith: 'abcd'.
	text textAlign: #right.
	text positionX: 100.
	self assert: text anchor equals: 100 @ 0.
	self assert: text textBounds origin x equals: 60.
	text positionY: 30.
	self assert: text anchor equals: 100 @ 30
]

{ #category : 'tests' }
B5TextTests >> testRightAndBottomAlignedTextEndsAtItsAnchor [
	| text |
	text := self textWith: 'abcd'.
	text textAlign: #right vertical: #bottom.
	text position: 100 @ 100.
	self assert: text textBounds bottomRight equals: 100 @ 100
]

{ #category : 'tests' }
B5TextTests >> testStringAtBuildsATextAtThatPoint [
	| text |
	text := B5Text string: 'Hello' at: 40 @ 50.
	self assert: text text equals: 'Hello'.
	self assert: text anchor equals: 40 @ 50
]

{ #category : 'tests' }
B5TextTests >> testStrokeIsKeptButNotDrawnAsABox [
	| text form |
	text := B5Text string: 'HHHH' at: 20 @ 30.
	text
		textSize: 60;
		fill: Color red;
		stroke: Color blue;
		strokeWeight: 6.
	form := self formShowing: text.
	self assert: text stroke equals: Color blue.
	self assert: (self countPixelsOf: Color blue in: form) equals: 0
]

{ #category : 'tests' }
B5TextTests >> testTextLeadingIsTheDistanceBetweenLines [
	| text |
	text := self textWith: 'a' , String lf , 'b'.
	text textLeading: 30.
	self assert: (text textLayout lines collect: #origin) equals: { 0 @ 0. 0 @ 30 }.
	self assert: text textBounds extent equals: 10 @ 60
]

{ #category : 'tests' }
B5TextTests >> testTextSizeAlsoSetsTheLeading [
	| text |
	text := B5Text new.
	text textSize: 40.
	self assert: text textLeading equals: 50
]

{ #category : 'tests' }
B5TextTests >> testTextWidthIsTheWidthOfAString [
	| text |
	text := self textWith: 'abcd'.
	self assert: (text textWidth: 'abc') equals: 30.
	self assert: text textWidth equals: 40.
	self assert: text textAscent equals: 8.
	self assert: text textDescent equals: 2
]

{ #category : 'tests' }
B5TextTests >> testWrapCanBeChangedToChar [
	| text |
	text := self textWith: 'abcdef'.
	text maxWidth: 25.
	self assert: text children size equals: 1.
	text textWrap: #char.
	self assert: text children size equals: 3
]

{ #category : 'private' }
B5TextTests >> textWith: aString [
	"A text in a font with 10 per character"

	^ B5Text new
		  textFont: B5FixedWidthFont new;
		  text: aString;
		  yourself
]
