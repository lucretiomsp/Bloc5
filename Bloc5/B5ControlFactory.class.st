"
I build the p5js DOM controls. A B5Space owns one (`space controls`), so the space does not get a createButton:, createSlider:... method for each control, as it holds `randomSource` and `noiseSource` for random and noise.

Pattern: **Factory**. I build a control and answer it. I do not add it to the space: you do that, as with any shape (`space addChild: control`). There is no p5js `createP`: a paragraph is the B5Text you already have.

p5js mapping:
| p5 | Bloc5 |
|---|---|
| `createButton(label)` | `createButton:` |
| `createCheckbox(label, checked)` | `createCheckbox:checked:` |
| `createSlider(min, max, value, step)` | `createSlider:max:value:step:` |
| `createInput(text)` | `createInput:` |
| `createP(text)` | `B5Text string:at:` |
"
Class {
	#name : 'B5ControlFactory',
	#superclass : 'Object',
	#category : 'Bloc5-Controls',
	#package : 'Bloc5',
	#tag : 'Controls'
}

{ #category : 'creation' }
B5ControlFactory >> createButton: aString [
	"p5js createButton(label)"

	^ B5Button new
		  value: aString;
		  yourself
]

{ #category : 'creation' }
B5ControlFactory >> createCheckbox: aString checked: aBoolean [
	"p5js createCheckbox(label, checked)"

	^ B5Checkbox new
		  label: aString;
		  value: aBoolean;
		  yourself
]

{ #category : 'creation' }
B5ControlFactory >> createInput: aString [
	"p5js createInput(text)"

	^ B5Input new
		  value: aString;
		  yourself
]

{ #category : 'creation' }
B5ControlFactory >> createSlider: minNumber max: maxNumber value: aNumber step: stepNumber [
	"p5js createSlider(min, max, value, step)"

	^ B5Slider min: minNumber max: maxNumber value: aNumber step: stepNumber
]
