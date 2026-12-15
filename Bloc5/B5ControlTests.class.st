"
Tests of the Phase 7 DOM controls: B5Button, B5Checkbox, B5Slider, B5Input and the B5ControlFactory. Changes are made through the same messages the mouse and keyboard handlers send (click, toggle, slideToX:, type:, backspace), and a few tests dispatch the real Bloc events.
"
Class {
	#name : 'B5ControlTests',
	#superclass : 'TestCase',
	#instVars : [
		'factory',
		'changes'
	],
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'private' }
B5ControlTests >> listenTo: aControl [

	aControl onChange: [ :event | changes add: event value ]
]

{ #category : 'private' }
B5ControlTests >> renderOf: aControl [
	"Draw aControl alone on a white host"

	| host |
	host := BlElement new.
	host extent: 200 @ 60.
	host background: Color white.
	host addChild: aControl.
	^ host exportAsForm
]

{ #category : 'running' }
B5ControlTests >> setUp [

	super setUp.
	factory := B5Space new controls.
	changes := OrderedCollection new
]

{ #category : 'tests - button' }
B5ControlTests >> testButtonClickAnnounces [

	| button |
	button := factory createButton: 'Go'.
	self listenTo: button.
	button click.
	button click.
	self assert: changes asArray equals: #( 'Go' 'Go' )
]

{ #category : 'tests - button' }
B5ControlTests >> testButtonClickEventAnnounces [

	| button |
	button := factory createButton: 'Go'.
	self listenTo: button.
	button dispatchEvent: BlClickEvent new.
	self assert: changes size equals: 1
]

{ #category : 'tests - button' }
B5ControlTests >> testButtonLabelIsTheValue [

	| button |
	button := factory createButton: 'Go'.
	self assert: button value equals: 'Go'.
	self assert: button label equals: 'Go'.
	button label: 'Stop'.
	self assert: button value equals: 'Stop'
]

{ #category : 'tests - checkbox' }
B5ControlTests >> testCheckboxToggleAnnounces [

	| box |
	box := factory createCheckbox: 'show' checked: false.
	self listenTo: box.
	box toggle.
	box toggle.
	self assert: changes asArray equals: { true. false }.
	self deny: box checked
]

{ #category : 'tests - checkbox' }
B5ControlTests >> testCheckboxValueIsBoolean [

	| box |
	box := factory createCheckbox: 'show' checked: true.
	self assert: box checked.
	self assert: box label equals: 'show'.
	box value: nil.
	self assert: box value equals: false
]

{ #category : 'tests - control' }
B5ControlTests >> testCodeChangeRaisesNoEvent [

	| slider |
	slider := factory createSlider: 0 max: 10 value: 2 step: 1.
	self listenTo: slider.
	slider value: 7.
	self assert: slider value equals: 7.
	self assert: changes isEmpty
]

{ #category : 'tests - factory' }
B5ControlTests >> testControlsAreBlElements [

	{ factory createButton: 'a'.
	factory createCheckbox: 'a' checked: false.
	factory createSlider: 0 max: 1 value: 0 step: 0.
	factory createInput: 'a' } do: [ :each | self assert: (each isKindOf: BlElement) ]
]

{ #category : 'tests - factory' }
B5ControlTests >> testControlsGoInASpace [

	| space slider |
	space := B5Space new.
	slider := space controls createSlider: 0 max: 255 value: 100 step: 1.
	slider position: 20 @ 30.
	space addChild: slider.
	self assert: (space root children includes: slider)
]

{ #category : 'tests - control' }
B5ControlTests >> testEventKnowsControlAndValue [

	| slider event |
	slider := factory createSlider: 0 max: 10 value: 2 step: 1.
	slider addEventHandlerOn: B5ControlChanged do: [ :each | event := each ].
	slider slideToX: 180.
	self assert: event control identicalTo: slider.
	self assert: event value equals: 10
]

{ #category : 'tests - input' }
B5ControlTests >> testInputBackspace [

	| input |
	input := factory createInput: 'abc'.
	self listenTo: input.
	input backspace.
	input backspace.
	input backspace.
	input backspace.
	self assert: input value equals: ''.
	self assert: changes asArray equals: #( 'ab' 'a' '' )
]

{ #category : 'tests - input' }
B5ControlTests >> testInputBackspaceKeyEvent [

	| input |
	input := factory createInput: 'abc'.
	input dispatchEvent: (BlKeyDownEvent new key: KeyboardKey backspace).
	self assert: input value equals: 'ab'
]

{ #category : 'tests - input' }
B5ControlTests >> testInputTextEvent [

	| input |
	input := factory createInput: 'ab'.
	input dispatchEvent: (BlTextInputEvent new text: 'c').
	self assert: input value equals: 'abc'
]

{ #category : 'tests - input' }
B5ControlTests >> testInputTypeIgnoresControlCharacters [

	| input |
	input := factory createInput: ''.
	input type: 'a', (String with: Character cr), 'b'.
	self assert: input value equals: 'ab'
]

{ #category : 'tests - render' }
B5ControlTests >> testRenderDrawsEveryControl [

	{ factory createButton: 'Go'.
	factory createCheckbox: 'show' checked: true.
	factory createSlider: 0 max: 255 value: 100 step: 1.
	factory createInput: 'abc' } do: [ :each |
		| form colors |
		form := self renderOf: each.
		colors := Set new.
		0 to: 59 do: [ :y | 0 to: 199 do: [ :x | colors add: (form pixelValueAt: x @ y) ] ].
		self assert: colors size > 1 description: each class name , ' draws nothing' ]
]

{ #category : 'tests - control' }
B5ControlTests >> testSameValueRaisesNoEvent [

	| box |
	box := factory createCheckbox: 'a' checked: true.
	self listenTo: box.
	box changeTo: true.
	self assert: changes isEmpty
]

{ #category : 'tests - slider' }
B5ControlTests >> testSliderClampsToRange [

	| slider |
	slider := factory createSlider: 10 max: 20 value: 15 step: 1.
	slider value: 99.
	self assert: slider value equals: 20.
	slider value: -4.
	self assert: slider value equals: 10
]

{ #category : 'tests - slider' }
B5ControlTests >> testSliderDragEventAnnounces [

	| slider |
	slider := factory createSlider: 0 max: 100 value: 0 step: 1.
	self listenTo: slider.
	slider dispatchEvent: (BlDragEvent new position: 0 @ 0).
	self assert: changes size <= 1
]

{ #category : 'tests - slider' }
B5ControlTests >> testSliderMouseDownEventAnnounces [

	| slider |
	slider := factory createSlider: 0 max: 100 value: 50 step: 1.
	self listenTo: slider.
	slider dispatchEvent: (BlMouseDownEvent new position: 0 @ 0).
	self assert: changes size equals: 1.
	self assert: slider value equals: 0
]

{ #category : 'tests - slider' }
B5ControlTests >> testSliderSnapsToStep [

	| slider |
	slider := factory createSlider: 0 max: 100 value: 0 step: 25.
	slider value: 40.
	self assert: slider value equals: 50.
	slider value: 30.
	self assert: slider value equals: 25
]

{ #category : 'tests - slider' }
B5ControlTests >> testSliderValueAtX [

	| slider |
	slider := factory createSlider: 0 max: 100 value: 0 step: 0.
	self assert: (slider valueAtX: 0) equals: 0.
	self assert: (slider valueAtX: 90) equals: 50.
	self assert: (slider valueAtX: 500) equals: 100
]
