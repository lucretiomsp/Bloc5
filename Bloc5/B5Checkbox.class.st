"
I am p5js createCheckbox(label, checked). My value is a Boolean. A click on me toggles it and raises a B5ControlChanged.
```
| space box |
space := B5Space new.
box := space controls createCheckbox: 'show circle' checked: true.
box position: 20 @ 20.
box onChange: [ :event | event value ].
space addChild: box.
space show.
```
My look is a small square followed by my label. The square is filled when I am checked. `checked` and `checked:` are the p5js names for `value` and `value:`.
"
Class {
	#name : 'B5Checkbox',
	#superclass : 'B5Control',
	#instVars : [
		'box',
		'caption',
		'label'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'private' }
B5Checkbox >> buildView [

	self layout: (BlLinearLayout horizontal alignCenterLeft).
	self fitContent.
	box := BlElement new.
	box extent: 18 @ 18.
	box geometry: (BlRoundedRectangleGeometry cornerRadius: 3).
	box border: (BlBorder paint: Color gray width: 1.5).
	box margin: (BlInsets right: 6).
	label := 'checkbox'.
	caption := self textElementFor: label.
	self addChildren: { box. caption }.
	self addEventHandlerOn: BlClickEvent do: [ :event | self toggle ]
]

{ #category : 'accessing' }
B5Checkbox >> checked [
	"p5js checked()"

	^ value
]

{ #category : 'accessing' }
B5Checkbox >> checked: aBoolean [
	"p5js checked(bool)"

	self value: aBoolean
]

{ #category : 'private' }
B5Checkbox >> defaultValue [

	^ false
]

{ #category : 'accessing' }
B5Checkbox >> label [

	^ label
]

{ #category : 'accessing' }
B5Checkbox >> label: aString [

	label := aString asString.
	caption text: ((label asRopedText foreground: Color black) fontSize: 14)
]

{ #category : 'private' }
B5Checkbox >> normalize: aValue [

	^ aValue == true
]

{ #category : 'private' }
B5Checkbox >> refreshView [

	box background: (value
			 ifTrue: [ Color blue muchDarker ]
			 ifFalse: [ Color white ])
]

{ #category : 'user interaction' }
B5Checkbox >> toggle [
	"What a click does, also usable from code: flip the value and announce it"

	self changeTo: value not
]
