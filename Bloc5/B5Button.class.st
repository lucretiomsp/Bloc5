"
I am p5js createButton(label). My value is my label. A click on me raises a B5ControlChanged, so a button is listened to like any control:
```
| space button |
space := B5Space new.
button := space controls createButton: 'Clear'.
button position: 20 @ 20.
button onChange: [ space clear ].
space addChild: button.
space show.
```
My look is two Bloc elements, a rounded frame and a centered text. The frame lights up under the mouse.
"
Class {
	#name : 'B5Button',
	#superclass : 'B5Control',
	#instVars : [
		'label'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'private' }
B5Button >> buildView [

	self layout: BlFrameLayout new.
	self extent: 110 @ 30.
	self geometry: (BlRoundedRectangleGeometry cornerRadius: 4).
	self border: (BlBorder paint: Color gray width: 1).
	self background: self normalBackground.
	label := self textElementFor: ''.
	label constraintsDo: [ :constraints |
		constraints frame horizontal alignCenter.
		constraints frame vertical alignCenter ].
	self addChild: label.
	self addEventHandlerOn: BlClickEvent do: [ :event | self click ].
	self addEventHandlerOn: BlMouseEnterEvent do: [ :event | self background: self hoverBackground ].
	self addEventHandlerOn: BlMouseLeaveEvent do: [ :event | self background: self normalBackground ]
]

{ #category : 'user interaction' }
B5Button >> click [
	"What a click does, also usable from code: raise a B5ControlChanged"

	self announceChange
]

{ #category : 'private' }
B5Button >> defaultValue [

	^ 'button'
]

{ #category : 'private' }
B5Button >> hoverBackground [

	^ Color lightGray
]

{ #category : 'accessing' }
B5Button >> label [

	^ value
]

{ #category : 'accessing' }
B5Button >> label: aString [

	self value: aString
]

{ #category : 'private' }
B5Button >> normalBackground [

	^ Color veryVeryLightGray
]

{ #category : 'private' }
B5Button >> normalize: aValue [

	^ aValue asString
]

{ #category : 'private' }
B5Button >> refreshView [

	label text: ((value asRopedText foreground: Color black) fontSize: 14)
]
