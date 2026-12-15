"
Tests of B5TextStyle and of the symbol conversions of the alignment and wrap strategies (Phase 5).
"
Class {
	#name : 'B5TextStyleTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5TextStyleTests >> testAlignAcceptsSymbolsAndObjects [
	| style |
	style := B5TextStyle new.
	style align: #right vertical: #bottom.
	self assert: style horizontalAlign equals: B5HorizontalAlign right.
	self assert: style verticalAlign equals: B5VerticalAlign bottom.
	style align: B5HorizontalAlign center vertical: B5VerticalAlign baseline.
	self assert: style horizontalAlign equals: B5HorizontalAlign center.
	self assert: style verticalAlign equals: B5VerticalAlign baseline
]

{ #category : 'tests' }
B5TextStyleTests >> testAlignNamesAreFoundByAxis [

	self assert: #left asB5HorizontalAlign class equals: B5LeftAlign.
	self assert: #center asB5HorizontalAlign class equals: B5CenterAlign.
	self assert: #center asB5VerticalAlign class equals: B5MiddleAlign.
	self assert: #baseline asB5VerticalAlign class equals: B5BaselineAlign.
	self should: [ #baseline asB5HorizontalAlign ] raise: Error.
	self should: [ #left asB5VerticalAlign ] raise: Error
]

{ #category : 'tests' }
B5TextStyleTests >> testDefaults [
	| style |
	style := B5TextStyle new.
	self assert: style size equals: 16.
	self assert: style leading equals: 20.
	self assert: style horizontalAlign equals: B5HorizontalAlign left.
	self assert: style verticalAlign equals: B5VerticalAlign top.
	self assert: style wrap equals: B5TextWrap word.
	self assert: style emphasis equals: B5FontEmphasis normal
]

{ #category : 'tests' }
B5TextStyleTests >> testEmphasisAcceptsSymbol [
	| style |
	style := B5TextStyle new.
	style emphasis: #bold.
	self assert: style emphasis equals: B5FontEmphasis bold.
	self assert: style font emphasis equals: B5FontEmphasis bold
]

{ #category : 'tests' }
B5TextStyleTests >> testFontAcceptsNameAndFont [
	| style |
	style := B5TextStyle new.
	style size: 30.
	style font: 'Courier'.
	self assert: style font family equals: 'Courier'.
	self assert: style size equals: 30.
	style font: (B5Font family: 'Times' size: 30).
	self assert: style font family equals: 'Times'.
	self assert: style size equals: 30.
	style font: (B5Font family: 'Times' size: 12).
	self assert: style size equals: 12
]

{ #category : 'tests' }
B5TextStyleTests >> testLeadingFollowsTheSizeUntilItIsSet [
	| style |
	style := B5TextStyle new.
	style size: 40.
	self assert: style leading equals: 50.
	style leading: 70.
	self assert: style leading equals: 70.
	style size: 10.
	self assert: style leading equals: 12.5
]

{ #category : 'tests' }
B5TextStyleTests >> testSizeKeepsTheOtherAttributesOfTheFont [
	| style |
	style := B5TextStyle new.
	style family: 'Courier'.
	style emphasis: #italic.
	style size: 30.
	self assert: style font equals: (B5Font family: 'Courier' size: 30 emphasis: #italic)
]

{ #category : 'tests' }
B5TextStyleTests >> testStyleOwnsATextStyle [

	self assert: B5Style new textStyle class equals: B5TextStyle.
	self deny: B5Style new textStyle == B5Style new textStyle
]

{ #category : 'tests' }
B5TextStyleTests >> testWrapNamesAreFound [

	self assert: #word asB5TextWrap equals: B5TextWrap word.
	self assert: #char asB5TextWrap class equals: B5CharWrap.
	self should: [ #nothing asB5TextWrap ] raise: Error.
	self assert: (B5TextStyle new wrap: #char; wrap) equals: B5TextWrap char
]
