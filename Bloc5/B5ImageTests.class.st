"
Tests of B5Image (Phase 5): loading, pixel access, modes, tint and saving. The filters are in B5ImageFilterTests.
"
Class {
	#name : 'B5ImageTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5ImageTests >> assertColor: aColor equals: anotherColor [
	"Colors that went through 8 bits are only close to each other"

	self assert: ((aColor red - anotherColor red) abs < 0.01).
	self assert: ((aColor green - anotherColor green) abs < 0.01).
	self assert: ((aColor blue - anotherColor blue) abs < 0.01)
]

{ #category : 'private' }
B5ImageTests >> formShowing: anImage [
	"Draw anImage on a white host 20 by 20"

	anImage removeFromParent.
	^ (BlElement new
		   extent: 20 @ 20;
		   background: Color white;
		   addChild: anImage;
		   yourself) exportAsForm
]

{ #category : 'private' }
B5ImageTests >> solid: aColor extent: aPoint [

	^ B5Image fromForm: ((Form extent: aPoint depth: 32) fillColor: aColor)
]

{ #category : 'tests' }
B5ImageTests >> testCenterModeCentersTheImageOnItsPoint [
	| image form |
	image := self solid: Color green extent: 4 @ 4.
	image mode: #center.
	image at: 10 @ 10 size: 10 @ 10.
	form := self formShowing: image.
	self assertColor: (form colorAt: 6 @ 6) equals: Color green.
	self assertColor: (form colorAt: 14 @ 14) equals: Color green.
	self assertColor: (form colorAt: 3 @ 3) equals: Color white.
	self assertColor: (form colorAt: 16 @ 16) equals: Color white
]

{ #category : 'tests' }
B5ImageTests >> testColorAtPut [
	| image |
	image := B5Image width: 3 height: 2.
	image colorAt: 1 @ 1 put: Color red.
	self assertColor: (image colorAt: 1 @ 1) equals: Color red.
	self assert: (image colorAt: 0 @ 0) alpha equals: 0
]

{ #category : 'tests' }
B5ImageTests >> testCopyFromMakesANewImage [
	| image part |
	image := B5Image width: 4 height: 4.
	image colorAt: 2 @ 2 put: Color red.
	part := image copyFrom: (2 @ 2 corner: 4 @ 4).
	self assert: part sourceExtent equals: 2 @ 2.
	self assertColor: (part colorAt: 0 @ 0) equals: Color red.
	part colorAt: 0 @ 0 put: Color blue.
	self assertColor: (image colorAt: 2 @ 2) equals: Color red
]

{ #category : 'tests' }
B5ImageTests >> testCopyRegionScalesThePixels [
	| source target |
	source := self solid: Color red extent: 2 @ 2.
	target := self solid: Color white extent: 8 @ 8.
	target copy: (0 @ 0 corner: 2 @ 2) of: source to: (4 @ 4 corner: 8 @ 8).
	self assertColor: (target colorAt: 5 @ 5) equals: Color red.
	self assertColor: (target colorAt: 7 @ 7) equals: Color red.
	self assertColor: (target colorAt: 1 @ 1) equals: Color white
]

{ #category : 'tests' }
B5ImageTests >> testCornerModeIsTheDefault [
	| image form |
	image := self solid: Color green extent: 4 @ 4.
	image at: 5 @ 5 size: 10 @ 10.
	form := self formShowing: image.
	self assertColor: (form colorAt: 7 @ 7) equals: Color green.
	self assertColor: (form colorAt: 2 @ 2) equals: Color white
]

{ #category : 'tests' }
B5ImageTests >> testFactoryKnowsImage [

	self assert: (B5ShapeFactory named: #image) class equals: B5Image
]

{ #category : 'tests' }
B5ImageTests >> testFillDoesNotPaintAnImage [
	| image form |
	image := self solid: Color green extent: 4 @ 4.
	image fill: Color red.
	image at: 5 @ 5 size: 10 @ 10.
	form := self formShowing: image.
	self assert: image fill equals: Color red.
	self assertColor: (form colorAt: 7 @ 7) equals: Color green
]

{ #category : 'tests' }
B5ImageTests >> testFilterChangesThePixelsOfTheSource [
	| image |
	image := self solid: Color red extent: 2 @ 2.
	image filter: #invert.
	self assertColor: (image colorAt: 0 @ 0) equals: Color cyan.
	image filter: #threshold with: 0.5.
	self assertColor: (image colorAt: 0 @ 0) equals: Color white
]

{ #category : 'tests' }
B5ImageTests >> testFromFile [

	| space img file |
	file := FileReference newTempFilePrefix: 'b5image' suffix: '.png'.
	file binaryWriteStreamDo: [ :stream |
		PNGReadWriter putForm: (Form extent: 20 @ 10 depth: 32) onStream: stream ].
	space := B5Space new.
	img := B5Image fromFilePath: file fullName.
	space root addChild: img.
	self assert: img sourceForm extent equals: 20 @ 10.
	self assert: img filePath equals: file fullName.
	file ensureDelete
]

{ #category : 'tests' }
B5ImageTests >> testFromFormCopiesTheForm [
	| form image |
	form := (Form extent: 4 @ 4 depth: 32) fillColor: Color red.
	image := B5Image fromForm: form.
	form fillColor: Color blue.
	self assertColor: (image colorAt: 0 @ 0) equals: Color red.
	self assert: image sourceExtent equals: 4 @ 4
]

{ #category : 'tests' }
B5ImageTests >> testMaskUsesTheAlphaOfAnotherImage [
	| image mask |
	image := self solid: Color red extent: 2 @ 1.
	mask := B5Image width: 2 height: 1.
	mask colorAt: 1 @ 0 put: Color black.
	image mask: mask.
	self assert: (image colorAt: 0 @ 0) alpha equals: 0.
	self assert: (image colorAt: 1 @ 0) alpha equals: 1
]

{ #category : 'tests' }
B5ImageTests >> testResizeScalesTheSource [
	| image |
	image := self solid: Color red extent: 2 @ 2.
	image resize: 6 @ 4.
	self assert: image sourceExtent equals: 6 @ 4.
	self assertColor: (image colorAt: 5 @ 3) equals: Color red
]

{ #category : 'tests' }
B5ImageTests >> testSaveToAndLoadBack [
	| image file loaded |
	file := FileReference newTempFilePrefix: 'b5image' suffix: '.png'.
	image := self solid: Color red extent: 5 @ 3.
	image saveTo: file.
	loaded := B5Image fromFilePath: file fullName.
	self assert: loaded sourceExtent equals: 5 @ 3.
	self assertColor: (loaded colorAt: 4 @ 2) equals: Color red.
	file ensureDelete
]

{ #category : 'tests' }
B5ImageTests >> testSourceRectShowsAPart [
	| image form |
	image := B5Image width: 4 height: 2.
	image colorAt: 2 @ 0 put: Color red.
	image colorAt: 3 @ 0 put: Color red.
	image colorAt: 2 @ 1 put: Color red.
	image colorAt: 3 @ 1 put: Color red.
	image sourceRect: (2 @ 0 corner: 4 @ 2).
	image at: 0 @ 0 size: 10 @ 10.
	form := self formShowing: image.
	self assertColor: (form colorAt: 2 @ 2) equals: Color red.
	self assertColor: (form colorAt: 8 @ 8) equals: Color red
]

{ #category : 'tests' }
B5ImageTests >> testTintMultipliesWhatIsShownAndNoTintBringsItBack [
	| image form |
	image := self solid: Color white extent: 4 @ 4.
	image at: 0 @ 0 size: 10 @ 10.
	image tint: Color red.
	self assert: image tint equals: Color red.
	form := self formShowing: image.
	self assertColor: (form colorAt: 5 @ 5) equals: Color red.
	self assertColor: (image colorAt: 0 @ 0) equals: Color white.
	image noTint.
	self assert: image tint equals: Color white.
	form := self formShowing: image.
	self assertColor: (form colorAt: 5 @ 5) equals: Color white
]

{ #category : 'tests' }
B5ImageTests >> testWidthHeightMakesATransparentImage [
	| image |
	image := B5Image width: 30 height: 20.
	self assert: image sourceExtent equals: 30 @ 20.
	self assert: (image colorAt: 5 @ 5) alpha equals: 0
]
