"
I am an image, a la p5js **p5.Image** and **image()**: a bitmap that is drawn on the canvas, and that can be read, changed and filtered pixel by pixel.

I am a B5Shape, so I have a B5Style, transformations, events and the positioning modes. imageMode() is the mode of the shapes: mode: #corner (the default), #center or #corners, then at:size: is image(img, x, y, w, h) in that mode. My source is a Form of 32 bits. I paint it as my background, scaled to my extent, after the tint.

Pattern: **Decorator / Chain of Responsibility** for what changes the pixels (B5ImageFilter), **Null Object** for the tint that is not set (B5NoFilter) and **Template Method** inside the filters. refreshImage is the single place that turns source, sub rectangle, tint and extent into the background, and every message that changes one of them ends in it.

p5js mapping:
- loadImage(path) -> B5Image fromFilePath:
- createImage(w, h) -> B5Image width:height:
- image(img, x, y, w, h) -> at:size: (and position:, extent:)
- imageMode(m) -> mode:
- image(img, dx, dy, dw, dh, sx, sy, sw, sh) -> at:size: and sourceRect:
- tint(c), noTint() -> tint:, noTint
- filter(kind, param) -> filter: and filter:with:
- get(x, y), set(x, y, c) -> colorAt:, colorAt:put:
- get(x, y, w, h) -> copyFrom:
- copy(src, sx, sy, sw, sh, dx, dy, dw, dh) -> copy:of:to:
- mask(img) -> mask:
- resize(w, h) -> resize:
- save(name) -> saveTo:
- blend(), saveGif() and loadPixels/pixels[] are deferred (see docs/phases/phase-05-text-image.md). blend needs blendMode, which is in Phase 8.

fill: and noFill do not paint me (as in p5js, an image has no fill), but stroke: and strokeWeight: draw a border.

Usage:
```
| space img |
space := B5Space new.
img := B5Image fromFilePath: 'cat.png'.
img mode: #center; at: 300 @ 300 size: 200 @ 150.
img filter: #gray; tint: (Color red alpha: 0.5).
space addChild: img.
space show.
```
"
Class {
	#name : 'B5Image',
	#superclass : 'B5Shape',
	#instVars : [
		'filePath',
		'sourceRect',
		'sourceForm',
		'tintFilter'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Image class >> fromFilePath: aFilePath [
	"p5js loadImage(path): the image sizes itself to the file"

	^ self new fromFilePath: aFilePath; yourself
]

{ #category : 'instance creation' }
B5Image class >> fromForm: aForm [
	"An image of the pixels of aForm (copied)"

	^ self new sourceForm: aForm; yourself
]

{ #category : 'instance creation' }
B5Image class >> width: aWidth height: aHeight [
	"p5js createImage(w, h): a transparent image"

	^ self fromForm: (Form extent: aWidth @ aHeight depth: 32)
]

{ #category : 'pixels' }
B5Image >> colorAt: aPoint [
	"p5js get(x, y): the color of the pixel of the source"

	^ sourceForm colorAt: aPoint
]

{ #category : 'pixels' }
B5Image >> colorAt: aPoint put: aColor [
	"p5js set(x, y, color)"

	sourceForm colorAt: aPoint put: aColor asColor.
	self refreshImage
]

{ #category : 'pixels' }
B5Image >> copy: aRectangle of: aB5Image to: anotherRectangle [
	"p5js copy(srcImage, sx, sy, sw, sh, dx, dy, dw, dh): the pixels of aRectangle of aB5Image, scaled, replace those of anotherRectangle of me"

	((aB5Image sourceForm copy: aRectangle) scaledToExactSize: anotherRectangle extent)
		displayOn: sourceForm
		at: anotherRectangle origin
		rule: Form over.
	self refreshImage
]

{ #category : 'pixels' }
B5Image >> copyFrom: aRectangle [
	"p5js get(x, y, w, h): a new image of a part of my source"

	^ self class fromForm: (sourceForm copy: aRectangle)
]

{ #category : 'accessing' }
B5Image >> extent: aPoint [

	super extent: aPoint.
	self refreshImage
]

{ #category : 'accessing' }
B5Image >> filePath [

	^ filePath
]

{ #category : 'style' }
B5Image >> fill: aColor [
	"An image has no fill, as in p5js: the color is kept in the style, nothing is painted"

	style fill: aColor
]

{ #category : 'filtering' }
B5Image >> filter: aSymbolOrFilter [
	"p5js filter(kind): changes my pixels with a B5ImageFilter or the name of one (#gray #invert #opaque #threshold #posterize #blur #erode #dilate)"

	sourceForm := aSymbolOrFilter asB5ImageFilter applyTo: sourceForm.
	self refreshImage
]

{ #category : 'filtering' }
B5Image >> filter: aSymbol with: aNumber [
	"p5js filter(kind, param): #threshold with a level, #posterize with levels, #blur with a radius"

	self filter: (aSymbol asB5ImageFilter parameter: aNumber; yourself)
]

{ #category : 'initialization' }
B5Image >> fromFilePath: aFilePath [

	filePath := aFilePath.
	self sourceForm: (Form fromFileNamed: aFilePath)
]

{ #category : 'initialization' }
B5Image >> initialize [

	super initialize.
	tintFilter := B5ImageFilter none.
	self mode: #corner
]

{ #category : 'filtering' }
B5Image >> mask: aB5Image [
	"p5js mask(img): my alpha is multiplied by the alpha of aB5Image"

	self filter: (B5MaskFilter mask: aB5Image sourceForm)
]

{ #category : 'style' }
B5Image >> noFill [
	"An image has no fill, as in p5js"

	style noFill
]

{ #category : 'tinting' }
B5Image >> noTint [
	"p5js noTint()"

	style noTint.
	tintFilter := B5ImageFilter none.
	self refreshImage
]

{ #category : 'private' }
B5Image >> refreshImage [
	"The one place that turns the source, its sub rectangle, the tint and my extent into my background. The extent is read from the constraints, because Bloc answers 0@0 before the first layout"

	| target |
	target := self constraints horizontal resizer size @ self constraints vertical resizer size.
	(sourceForm isNil or: [ target isZero ]) ifTrue: [ ^ self ].
	self background: ((tintFilter applyTo: self sourceOrSub) scaledToExactSize: target)
]

{ #category : 'accessing' }
B5Image >> resize: aPoint [
	"p5js resize(w, h): my source is scaled to aPoint, and so am I"

	sourceForm := sourceForm scaledToExactSize: aPoint.
	sourceRect := nil.
	self extent: aPoint
]

{ #category : 'saving' }
B5Image >> saveTo: aFileNameOrReference [
	"p5js save(name): write my source (not the tint) as a PNG file"

	aFileNameOrReference asFileReference binaryWriteStreamDo: [ :stream |
		PNGReadWriter putForm: sourceForm onStream: stream ]
]

{ #category : 'accessing' }
B5Image >> sourceExtent [
	"The size of the source, not of what is shown"

	^ sourceForm extent
]

{ #category : 'accessing' }
B5Image >> sourceForm [

	^ sourceForm
]

{ #category : 'initialization' }
B5Image >> sourceForm: aForm [
	"My source is a 32 bits copy of aForm, and I take its size"

	sourceForm := (aForm asFormOfDepth: 32) copy: aForm boundingBox.
	sourceRect := nil.
	self extent: sourceForm extent
]

{ #category : 'accessing' }
B5Image >> sourceOrSub [

	^ sourceRect
		  ifNil: [ sourceForm ]
		  ifNotNil: [ sourceForm copy: sourceRect ]
]

{ #category : 'accessing' }
B5Image >> sourceRect [

	^ sourceRect
]

{ #category : 'accessing' }
B5Image >> sourceRect: aRectangle [
	"The part of the source that is shown (sx, sy, sw, sh of p5js image()). nil for all of it"

	sourceRect := aRectangle.
	self refreshImage
]

{ #category : 'tinting' }
B5Image >> tint [
	"p5js tint(): the color I am multiplied by (white when there is none)"

	^ style tint
]

{ #category : 'tinting' }
B5Image >> tint: aColor [
	"p5js tint(color): every channel of what is shown is multiplied by that of aColor. The source is not changed, noTint brings it back"

	style tint: aColor.
	tintFilter := B5ImageFilter tint: style tint.
	self refreshImage
]
