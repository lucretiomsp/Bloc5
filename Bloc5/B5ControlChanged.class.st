"
I am the Bloc event a B5Control raises when the user changes its value (a click on a button, a toggled checkbox, a dragged slider, a typed letter).

Pattern: **Observer**, through the event system Bloc already has. There is no p5js style callback: listen to me the Bloc way,
```
slider addEventHandlerOn: B5ControlChanged do: [ :event | event value ].
```
or with the shortcut `slider onChange: [ :event | event value ]`. I know my control and its value at the moment of the change.

A change made from code (`value:`) raises no event, as in p5js: only the user does.
"
Class {
	#name : 'B5ControlChanged',
	#superclass : 'BlEvent',
	#instVars : [
		'control'
	],
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'accessing' }
B5ControlChanged >> control [
	"The B5Control that changed"

	^ control
]

{ #category : 'accessing' }
B5ControlChanged >> control: aB5Control [

	control := aB5Control
]

{ #category : 'accessing' }
B5ControlChanged >> value [
	"The value of the control after the change"

	^ control value
]
