"
Tests of the B5ImageFilter hierarchy (Phase 5): every filter on a tiny Form, the chain, the null filter and the factory.
"
Class {
	#name : 'B5ImageFilterTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5ImageFilterTests >> assertColor: aColor equals: anotherColor [

	self assert: ((aColor red - anotherColor red) abs < 0.01).
	self assert: ((aColor green - anotherColor green) abs < 0.01).
	self assert: ((aColor blue - anotherColor blue) abs < 0.01)
]

{ #category : 'private' }
B5ImageFilterTests >> row: aCollectionOfColors [
	"A Form one pixel high with those colors"

	| form |
	form := Form extent: aCollectionOfColors size @ 1 depth: 32.
	aCollectionOfColors withIndexDo: [ :each :index | form colorAt: index - 1 @ 0 put: each ].
	^ form
]

{ #category : 'tests' }
B5ImageFilterTests >> testBlurAveragesTheNeighbours [
	| result |
	result := (B5ImageFilter blur: 1) applyTo: (self row: { Color black. Color white. Color black }).
	self assertColor: (result colorAt: 1 @ 0) equals: (Color gray: 1 / 3).
	self assertColor: (result colorAt: 0 @ 0) equals: (Color gray: 0.5)
]

{ #category : 'tests' }
B5ImageFilterTests >> testChainAppliesTheFiltersInOrder [
	| chain result |
	chain := B5ImageFilter gray , B5ImageFilter invert , (B5ImageFilter threshold: 0.5).
	self assert: chain filters size equals: 3.
	self assert: (chain , B5ImageFilter opaque) filters size equals: 4.
	result := chain applyTo: (self row: { Color white. Color black }).
	self assertColor: (result colorAt: 0 @ 0) equals: Color black.
	self assertColor: (result colorAt: 1 @ 0) equals: Color white
]

{ #category : 'tests' }
B5ImageFilterTests >> testDilateTakesTheLightestNeighbour [
	| result |
	result := B5ImageFilter dilate applyTo: (self row: { Color black. Color black. Color white. Color black. Color black }).
	self assertColor: (result colorAt: 0 @ 0) equals: Color black.
	self assertColor: (result colorAt: 1 @ 0) equals: Color white.
	self assertColor: (result colorAt: 3 @ 0) equals: Color white.
	self assertColor: (result colorAt: 4 @ 0) equals: Color black
]

{ #category : 'tests' }
B5ImageFilterTests >> testErodeTakesTheDarkestNeighbour [
	| result |
	result := B5ImageFilter erode applyTo: (self row: { Color white. Color white. Color black. Color white. Color white }).
	self assertColor: (result colorAt: 0 @ 0) equals: Color white.
	self assertColor: (result colorAt: 1 @ 0) equals: Color black.
	self assertColor: (result colorAt: 3 @ 0) equals: Color black.
	self assertColor: (result colorAt: 4 @ 0) equals: Color white
]

{ #category : 'tests' }
B5ImageFilterTests >> testFilterNeverChangesItsSource [
	| form |
	form := self row: { Color red }.
	B5ImageFilter invert applyTo: form.
	B5ImageFilter blur applyTo: form.
	self assertColor: (form colorAt: 0 @ 0) equals: Color red
]

{ #category : 'tests' }
B5ImageFilterTests >> testGrayKeepsOnlyTheBrightness [
	| gray |
	gray := (B5ImageFilter gray applyTo: (self row: { Color red })) colorAt: 0 @ 0.
	self assert: (gray red closeTo: 0.299 epsilon: 0.01).
	self assert: (gray green closeTo: gray red).
	self assert: (gray blue closeTo: gray red)
]

{ #category : 'tests' }
B5ImageFilterTests >> testInvertTurnsTheChannelsOver [
	| result |
	result := B5ImageFilter invert applyTo: (self row: { Color red. Color black }).
	self assertColor: (result colorAt: 0 @ 0) equals: Color cyan.
	self assertColor: (result colorAt: 1 @ 0) equals: Color white
]

{ #category : 'tests' }
B5ImageFilterTests >> testMaskIsAFilterToo [
	| result |
	result := (B5MaskFilter mask: (self row: { Color transparent. Color black })) applyTo: (self row: { Color red. Color red }).
	self assert: (result colorAt: 0 @ 0) alpha equals: 0.
	self assert: (result colorAt: 1 @ 0) alpha equals: 1.
	self assert: (B5ImageFilter gray , (B5MaskFilter mask: (self row: { Color black }))) filters size equals: 2
]

{ #category : 'tests' }
B5ImageFilterTests >> testNamedFindsTheFilter [

	self assert: (B5ImageFilter named: #gray) class equals: B5GrayFilter.
	self assert: #posterize asB5ImageFilter class equals: B5PosterizeFilter.
	self assert: #erode asB5ImageFilter filterName equals: #erode.
	self assert: B5ImageFilter gray asB5ImageFilter class equals: B5GrayFilter.
	self should: [ B5ImageFilter named: #unknown ] raise: Error
]

{ #category : 'tests' }
B5ImageFilterTests >> testNoFilterAnswersTheSameForm [
	| form |
	form := self row: { Color red }.
	self assert: (B5ImageFilter none applyTo: form) identicalTo: form
]

{ #category : 'tests' }
B5ImageFilterTests >> testOpaqueGivesFullAlpha [
	| result |
	result := B5ImageFilter opaque applyTo: (self row: { Color transparent }).
	self assert: (result colorAt: 0 @ 0) alpha equals: 1
]

{ #category : 'tests' }
B5ImageFilterTests >> testParameterIsOnlyForTheFiltersThatHaveOne [

	self assert: (B5ImageFilter named: #threshold) level equals: 0.5.
	self assert: ((B5ImageFilter named: #threshold) parameter: 0.2; yourself) level equals: 0.2.
	self assert: (B5ImageFilter posterize: 1) levels equals: 2.
	self assert: (B5ImageFilter blur: 3) radius equals: 3.
	self should: [ B5ImageFilter gray parameter: 3 ] raise: Error
]

{ #category : 'tests' }
B5ImageFilterTests >> testPosterizeKeepsSomeLevels [
	| result |
	result := (B5ImageFilter posterize: 2) applyTo: (self row: { Color r: 0.8 g: 0.2 b: 0.6 }).
	self assertColor: (result colorAt: 0 @ 0) equals: (Color r: 1 g: 0 b: 1)
]

{ #category : 'tests' }
B5ImageFilterTests >> testThresholdMakesBlackAndWhite [
	| result |
	result := (B5ImageFilter threshold: 0.5) applyTo: (self row: { Color r: 0.8 g: 0.8 b: 0.8. Color r: 0.2 g: 0.2 b: 0.2 }).
	self assertColor: (result colorAt: 0 @ 0) equals: Color white.
	self assertColor: (result colorAt: 1 @ 0) equals: Color black
]

{ #category : 'tests' }
B5ImageFilterTests >> testTintMultipliesTheChannels [
	| result |
	result := (B5ImageFilter tint: (Color r: 1 g: 0.5 b: 0)) applyTo: (self row: { Color white. Color blue }).
	self assertColor: (result colorAt: 0 @ 0) equals: (Color r: 1 g: 0.5 b: 0).
	self assertColor: (result colorAt: 1 @ 0) equals: Color black
]
