"
I am B5Image, a Bloc5 shape that draws a bitmap image to the canvas.
I mirror the p5.js `image()` function.

Unlike my geometry-driven siblings, I have no Bl*Geometry. My source is a
Pharo Form, which I paint as my background, scaled to my extent.

## Public API
- `B5Image fromFilePath: aFileName` loads the Form and sizes me to it.
- `position:` places me; `positionX:` / `positionY:` change one axis.
- `extent:` scales me to a destination width/height (dw, dh).
- `sourceRect:` selects a subsection of the source (sx, sy, sw, sh); nil
  draws the full image.

## Instance Variables
- filePath:   <String> the file the image was loaded from.
- sourceForm: <Form> the full source image.
- sourceRect: <Rectangle | nil> subsection of the source to draw.

## Implementation Notes
- `updateBackground` is the single place that turns source + extent into my
  background. Every setter that changes either one calls it.
- I am a plain BlElement, so p5's imageMode() (corner/center) is not honoured
  yet. p5 `fit` (CONTAIN/COVER) and xAlign/yAlign are deferred too.

## Example
    | space img |
    space := B5Space new.
    img := B5Image fromFilePath: 'cat.png'.
    img position: 50 @ 50.
    space addChild: img.
    space show
"
Class {
	#name : 'B5Image',
	#superclass : 'BlElement',
	#traits : 'B5EventHandler + B5OnePointPosition',
	#classTraits : 'B5EventHandler classTrait + B5OnePointPosition classTrait',
	#instVars : [
		'filePath',
		'sourceRect',
		'sourceForm'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Image class >> fromFilePath: aFilePath [

	^ self new fromFilePath: aFilePath; yourself
]

{ #category : 'accessing' }
B5Image >> extent: aPoint [

	super extent: aPoint.
	self updateBackground
]

{ #category : 'accessing' }
B5Image >> filePath [

	^ filePath
]

{ #category : 'initialization' }
B5Image >> fromFilePath: aFilePath [

	filePath := aFilePath.
	sourceForm := Form fromFileNamed: aFilePath.
	sourceRect := nil.
	self extent: sourceForm extent
]

{ #category : 'accessing' }
B5Image >> sourceForm [

	^ sourceForm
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

	sourceRect := aRectangle.
	self updateBackground
]

{ #category : 'private' }
B5Image >> updateBackground [

	(sourceForm isNil or: [ self extent isZero ]) ifTrue: [ ^ self ].
	self background: (self sourceOrSub scaledToSize: self extent)
]
