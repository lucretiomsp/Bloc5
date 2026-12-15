"
I am p5js createInput(text). My value is a String. A click gives me the keyboard focus, then what is typed is added to my value and the backspace key removes the last letter. Each edit raises a B5ControlChanged, like the p5js `input` event.
```
| space input |
space := B5Space new.
input := space controls createInput: 'hello'.
input position: 20 @ 20.
input onChange: [ :event | event value ].
space addChild: input.
space show.
```
I am a small text field: only the end of the text is edited (no cursor, no selection). My frame turns blue while I have the focus.
"
Class {
	#name : 'B5Input',
	#superclass : 'B5Control',
	#instVars : [
		'textElement'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'user interaction' }
B5Input >> backspace [
	"What the backspace key does, also usable from code: remove the last letter"

	value ifNotEmpty: [ self changeTo: value allButLast ]
]

{ #category : 'private' }
B5Input >> buildView [

	self layout: BlFrameLayout new.
	self extent: 160 @ 28.
	self padding: (BlInsets all: 5).
	self geometry: (BlRoundedRectangleGeometry cornerRadius: 3).
	self background: Color white.
	self border: self unfocusedBorder.
	self focusability: BlFocusability after.
	textElement := self textElementFor: ''.
	self addChild: textElement.
	self addEventHandlerOn: BlMouseDownEvent do: [ :event | self requestFocus ].
	self addEventHandlerOn: BlFocusInEvent do: [ :event | self border: self focusedBorder ].
	self addEventHandlerOn: BlFocusOutEvent do: [ :event | self border: self unfocusedBorder ].
	self addEventHandlerOn: BlTextInputEvent do: [ :event | self type: event text asString ].
	self addEventHandlerOn: BlKeyDownEvent do: [ :event |
		event key = KeyboardKey backspace ifTrue: [ self backspace ] ]
]

{ #category : 'private' }
B5Input >> defaultValue [

	^ ''
]

{ #category : 'private' }
B5Input >> focusedBorder [

	^ BlBorder paint: Color blue width: 2
]

{ #category : 'private' }
B5Input >> normalize: aValue [

	^ aValue asString
]

{ #category : 'private' }
B5Input >> refreshView [

	textElement text: ((value asRopedText foreground: Color black) fontSize: 14)
]

{ #category : 'user interaction' }
B5Input >> type: aString [
	"What typing aString does, also usable from code: add its printable letters at the end"

	| letters |
	letters := aString select: [ :each | each asInteger >= 32 ].
	letters ifNotEmpty: [ self changeTo: value , letters ]
]

{ #category : 'private' }
B5Input >> unfocusedBorder [

	^ BlBorder paint: Color gray width: 1
]
