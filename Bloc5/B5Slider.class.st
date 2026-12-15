"
I am p5js createSlider(min, max, value, step). My value is a number between my `min` and my `max`, on a multiple of my `step` from `min`. A click or a drag on me moves the thumb and raises a B5ControlChanged.
```
| space slider |
space := B5Space new.
slider := space controls createSlider: 0 max: 255 value: 100 step: 1.
slider position: 20 @ 20.
slider onChange: [ :event | space background: (Color gray: event value / 255) ].
space addChild: slider.
space show.
```
My look is a thin track and a round thumb. `normalize:` is the one place that clamps and snaps a value, so a value set from code, from a click or from a drag all end up acceptable. The mouse position becomes a value in `valueAtX:`.
"
Class {
	#name : 'B5Slider',
	#superclass : 'B5Control',
	#instVars : [
		'min',
		'max',
		'step',
		'thumb'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'instance creation' }
B5Slider class >> min: minNumber max: maxNumber value: aNumber step: stepNumber [

	^ self new
		  min: minNumber max: maxNumber step: stepNumber;
		  value: aNumber;
		  yourself
]

{ #category : 'accessing' }
B5Slider class >> width [
	"The width of a slider, in pixels (use extent: to change one)"

	^ 180
]

{ #category : 'private' }
B5Slider >> buildView [
	| track |
	self extent: self class width @ 24.
	track := BlElement new.
	track extent: self travel @ 4.
	track geometry: (BlRoundedRectangleGeometry cornerRadius: 2).
	track background: Color lightGray.
	track position: (self thumbSize / 2) @ 10.
	thumb := BlElement new.
	thumb extent: self thumbSize @ self thumbSize.
	thumb geometry: BlCircleGeometry new.
	thumb background: Color blue muchDarker.
	self addChildren: { track. thumb }.
	self addEventHandlerOn: BlMouseDownEvent do: [ :event | self slideToX: event localPosition x ].
	self addEventHandlerOn: BlDragStartEvent do: [ :event | event consumed: true ].
	self addEventHandlerOn: BlDragEvent do: [ :event |
		event consumed: true.
		self slideToX: event localPosition x ]
]

{ #category : 'private' }
B5Slider >> defaultValue [

	^ min
]

{ #category : 'accessing' }
B5Slider >> fraction [
	"Where the value is between min (0) and max (1)"

	max = min ifTrue: [ ^ 0 ].
	^ (value - min) / (max - min)
]

{ #category : 'initialization' }
B5Slider >> initialize [
	"The range is needed before the first value is normalized"

	min := 0.
	max := 255.
	step := 1.
	super initialize
]

{ #category : 'accessing' }
B5Slider >> max [

	^ max
]

{ #category : 'accessing' }
B5Slider >> min [

	^ min
]

{ #category : 'accessing' }
B5Slider >> min: minNumber max: maxNumber step: stepNumber [
	"Change the range. The value is brought back into it"

	min := minNumber.
	max := maxNumber.
	step := stepNumber.
	self value: value
]

{ #category : 'private' }
B5Slider >> normalize: aNumber [
	"Snap aNumber to a multiple of step from min, then keep it between min and max"

	| snapped |
	snapped := step > 0
		           ifTrue: [ min + ((aNumber - min / step) rounded * step) ]
		           ifFalse: [ aNumber ].
	^ snapped constrainFrom: min to: max
]

{ #category : 'private' }
B5Slider >> refreshView [

	thumb position: (self fraction * self travel) @ ((24 - self thumbSize) / 2)
]

{ #category : 'user interaction' }
B5Slider >> slideToX: anInteger [
	"What a mouse at anInteger (in my coordinates) does, also usable from code"

	self changeTo: (self valueAtX: anInteger)
]

{ #category : 'accessing' }
B5Slider >> step [

	^ step
]

{ #category : 'private' }
B5Slider >> thumbSize [

	^ 16
]

{ #category : 'private' }
B5Slider >> travel [
	"How far the thumb can move, in pixels"

	^ self class width - self thumbSize
]

{ #category : 'user interaction' }
B5Slider >> valueAtX: anInteger [
	"The value under a mouse at anInteger, in my coordinates (the thumb is centered on the mouse)"

	| fraction |
	fraction := ((anInteger - (self thumbSize / 2)) / self travel) constrainFrom: 0 to: 1.
	^ min + (fraction * (max - min))
]
