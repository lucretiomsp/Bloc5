"
I am the parent of the p5js DOM controls (createButton, createCheckbox, createSlider, createInput). I am a plain Bloc element, so a control is added to a space like any shape (`space addChild: control`), is placed with `position:` and sized with `extent:`, and listens to events the Bloc way. I need no sketch.

Pattern: **Template Method**. `initialize` always runs the same two steps, `buildView` (create the children and the handlers, once) and `refreshView` (show the current value, every time the value changes). A subclass fills in four hooks:
- `defaultValue`: the value a new control starts with
- `normalize:`: turn a value into an acceptable one (a slider clamps it, a checkbox answers a Boolean)
- `buildView`
- `refreshView`

Two ways to change the value, as in p5js:
- `value:` is a change made from code. It shows the value and raises nothing.
- `changeTo:` is a change made by the user. It shows the value and raises a B5ControlChanged event, but only if the value really changed.

p5js mapping: `elt.value()` -> `value`, `elt.value(v)` -> `value:`, `elt.position(x, y)` -> `position:`, `elt.size(w, h)` -> `extent:`, `elt.input(fn)` / `elt.changed(fn)` -> `onChange:` or `addEventHandlerOn: B5ControlChanged do:`.
"
Class {
	#name : 'B5Control',
	#superclass : 'BlElement',
	#traits : 'B5EventHandler',
	#classTraits : 'B5EventHandler classTrait',
	#instVars : [
		'value'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'testing' }
B5Control class >> isAbstract [

	^ self == B5Control
]

{ #category : 'private' }
B5Control >> announceChange [
	"Raise a B5ControlChanged on me"

	self dispatchEvent: (B5ControlChanged new
			 control: self;
			 yourself)
]

{ #category : 'private' }
B5Control >> buildView [
	"Hook: create the children and the event handlers (once)"

	self subclassResponsibility
]

{ #category : 'user interaction' }
B5Control >> changeTo: aValue [
	"The user changed my value: show it and announce it, unless it is the same value"

	| newValue |
	newValue := self normalize: aValue.
	newValue = value ifTrue: [ ^ self ].
	value := newValue.
	self refreshView.
	self announceChange
]

{ #category : 'private' }
B5Control >> defaultValue [
	"Hook: the value of a new control"

	^ self subclassResponsibility
]

{ #category : 'initialization' }
B5Control >> initialize [

	super initialize.
	value := self normalize: self defaultValue.
	self buildView.
	self refreshView
]

{ #category : 'private' }
B5Control >> normalize: aValue [
	"Hook: answer the acceptable value for aValue (by default, aValue itself)"

	^ aValue
]

{ #category : 'event handling' }
B5Control >> onChange: aBlock [
	"A shortcut for addEventHandlerOn: B5ControlChanged do:. aBlock takes the event or no argument"

	self addEventHandlerOn: B5ControlChanged do: [ :event | aBlock cull: event ]
]

{ #category : 'private' }
B5Control >> refreshView [
	"Hook: show my value"

	self subclassResponsibility
]

{ #category : 'private' }
B5Control >> textElementFor: aString [
	"A Bloc text element that draws aString in black, the one label look of all the controls"

	^ BlTextElement new text: ((aString asRopedText foreground: Color black) fontSize: 14)
]

{ #category : 'accessing' }
B5Control >> value [
	"p5js value()"

	^ value
]

{ #category : 'accessing' }
B5Control >> value: aValue [
	"p5js value(v): a change made from code, so no event is raised"

	value := self normalize: aValue.
	self refreshView
]
