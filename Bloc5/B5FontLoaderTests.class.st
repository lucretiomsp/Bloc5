"
Tests of B5FontLoader (loadFont, Phase 5). The font file is written from the font Bloc embeds, so no test depends on the fonts of the machine.
"
Class {
	#name : 'B5FontLoaderTests',
	#superclass : 'TestCase',
	#instVars : [
		'directory'
	],
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'running' }
B5FontLoaderTests >> setUp [

	super setUp.
	directory := (FileLocator temp / ('b5fonts' , UUID new asString36)) ensureCreateDirectory
]

{ #category : 'running' }
B5FontLoaderTests >> tearDown [

	directory ensureDeleteAll.
	super tearDown
]

{ #category : 'support' }
B5FontLoaderTests >> writtenFont [
	"A font file in the temporary directory"

	| file |
	file := directory / AeSourceCodePro_Italic originalFileName.
	file binaryWriteStreamDo: [ :stream | stream nextPutAll: AeSourceCodePro_Italic fontContentsData ].
	^ file
]

{ #category : 'tests' }
B5FontLoaderTests >> testAvailableFamiliesIncludeTheLoadedOne [
	| loader |
	loader := B5FontLoader new.
	loader load: self writtenFont.
	self assert: (loader includesFamily: 'Source Code Pro').
	self assert: (loader availableFamilies includes: 'Source Code Pro')
]

{ #category : 'tests' }
B5FontLoaderTests >> testLoadAllInSkipsOtherFiles [
	| fonts |
	self writtenFont.
	(directory / 'notes.txt') writeStreamDo: [ :stream | stream nextPutAll: 'not a font' ].
	fonts := B5FontLoader new loadAllIn: directory.
	self assert: fonts size equals: 1.
	self assert: fonts first family equals: 'Source Code Pro'
]

{ #category : 'tests' }
B5FontLoaderTests >> testLoadAnswersAFontOfTheFamilyOfTheFile [
	| font |
	font := B5FontLoader new load: self writtenFont.
	self assert: font family equals: 'Source Code Pro'.
	self assert: font size equals: 16
]

{ #category : 'tests' }
B5FontLoaderTests >> testLoadAcceptsAPath [
	self assert: (B5FontLoader new load: self writtenFont fullName) family equals: 'Source Code Pro'
]

{ #category : 'tests' }
B5FontLoaderTests >> testLoadedFontMeasuresText [
	| font |
	font := B5FontLoader new load: self writtenFont.
	self assert: (font widthOf: 'Hello') > 0
]

{ #category : 'tests' }
B5FontLoaderTests >> testMissingFileSignalsAnError [

	self should: [ B5FontLoader new load: directory / 'nothing.ttf' ] raise: B5FontLoadError
]

{ #category : 'tests' }
B5FontLoaderTests >> testNotAFontSignalsAnError [
	| file |
	file := directory / 'fake.ttf'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'not a font' ].
	self should: [ B5FontLoader new load: file ] raise: B5FontLoadError
]

{ #category : 'tests' }
B5FontLoaderTests >> testSpaceAndFontLoadFont [
	| space |
	space := B5Space new.
	self assert: (space loadFont: self writtenFont) family equals: 'Source Code Pro'.
	self assert: (B5Font loadFrom: self writtenFont) family equals: 'Source Code Pro'.
	self assert: space availableFonts isEmpty not
]
