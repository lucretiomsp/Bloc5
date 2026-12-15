"
Tests of B5Font and of the B5FontEmphasis strategies (Phase 5).
"
Class {
	#name : 'B5FontTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5FontTests >> testApplyToConfiguresTheText [
	| log builder |
	log := OrderedCollection new.
	builder := B5RecordingBuilder on: log.
	(B5Font family: 'Courier' size: 20 emphasis: #bold) applyTo: builder.
	self assert: log asArray equals: #( fontName: fontSize: bold )
]

{ #category : 'tests' }
B5FontTests >> testAscentAndDescentArePositive [
	| font |
	font := B5Font family: 'Helvetica' size: 30.
	self assert: font ascent > 0.
	self assert: font descent > 0.
	self assert: font lineHeight equals: font ascent + font descent
]

{ #category : 'tests' }
B5FontTests >> testBiggerFontIsWider [

	self assert: ((B5Font family: 'Helvetica' size: 40) widthOf: 'Hello') > ((B5Font family: 'Helvetica' size: 20) widthOf: 'Hello')
]

{ #category : 'tests' }
B5FontTests >> testDefaults [
	| font |
	font := B5Font new.
	self assert: font family equals: 'Helvetica'.
	self assert: font size equals: 16.
	self assert: font emphasis equals: B5FontEmphasis normal
]

{ #category : 'tests - emphasis' }
B5FontTests >> testEmphasisAppliesItselfToText [
	| log builder |
	log := OrderedCollection new.
	builder := B5RecordingBuilder on: log.
	{ B5FontEmphasis normal. B5FontEmphasis italic. B5FontEmphasis bold. B5FontEmphasis boldItalic } do: [ :each | each applyTo: builder ].
	self assert: log asArray equals: #( italic bold bold italic )
]

{ #category : 'tests - emphasis' }
B5FontTests >> testEmphasisIsEqualByClass [

	self assert: B5FontEmphasis bold equals: B5FontEmphasis bold.
	self deny: B5FontEmphasis bold = B5FontEmphasis italic.
	self assert: B5FontEmphasis bold hash equals: B5FontEmphasis bold hash
]

{ #category : 'tests - emphasis' }
B5FontTests >> testEmphasisNamedFindsTheEmphasis [

	self assert: (B5FontEmphasis named: #normal) class equals: B5NormalEmphasis.
	self assert: #boldItalic asB5FontEmphasis class equals: B5BoldItalicEmphasis.
	self assert: B5FontEmphasis italic emphasisName equals: #italic.
	self should: [ B5FontEmphasis named: #unknown ] raise: Error
]

{ #category : 'tests' }
B5FontTests >> testEqualFontsAreEqual [

	self assert: (B5Font family: 'Courier' size: 12) equals: (B5Font family: 'Courier' size: 12).
	self assert: (B5Font family: 'Courier' size: 12) hash equals: (B5Font family: 'Courier' size: 12) hash.
	self deny: (B5Font family: 'Courier' size: 12) = (B5Font family: 'Courier' size: 14).
	self deny: (B5Font family: 'Courier' size: 12) = (B5Font family: 'Courier' size: 12 emphasis: #bold)
]

{ #category : 'tests' }
B5FontTests >> testStringConvertsToFont [

	self assert: 'Courier' asB5Font family equals: 'Courier'.
	self assert: 'Courier' asB5Font asB5Font equals: 'Courier' asB5Font
]

{ #category : 'tests' }
B5FontTests >> testWidthGrowsWithTheString [
	| font |
	font := B5Font new.
	self assert: (font widthOf: '') equals: 0.
	self assert: (font widthOf: 'a') > 0.
	self assert: (font widthOf: 'ab') > (font widthOf: 'a').
	self assert: (font widthOf: 'a ') > (font widthOf: 'a')
]

{ #category : 'tests' }
B5FontTests >> testWidthIsRemembered [
	| font |
	font := B5Font new.
	self assert: (font widthOf: 'Hello') equals: (font widthOf: 'Hello')
]

{ #category : 'tests' }
B5FontTests >> testWithAnswersANewFont [
	| font |
	font := B5Font family: 'Courier' size: 12.
	self assert: (font withSize: 20) size equals: 20.
	self assert: (font withFamily: 'Times') family equals: 'Times'.
	self assert: (font withEmphasis: #italic) emphasis equals: B5FontEmphasis italic.
	self assert: font size equals: 12.
	self assert: font family equals: 'Courier'.
	self assert: font emphasis equals: B5FontEmphasis normal
]
