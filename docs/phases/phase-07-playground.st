"Phase 7 playground (DOM controls). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-07-data-dom.md and says what you should see.
 Load the Bloc5 package first. Close the window before running the next block.
 Use the mouse and the keyboard on the controls: the blocks print what they receive in the Transcript
 (Tools > Transcript)."


"=== 1. The four controls ===
Expected: a gray 'Clear' button, a checkbox 'show circle' (filled), a slider with the thumb near the middle,
and a text field with 'hello'. Nothing is connected yet."
| space |
space := B5Space new.
space addChildren: {
		(space controls createButton: 'Clear') position: 20 @ 20; yourself.
		(space controls createCheckbox: 'show circle' checked: true) position: 20 @ 70; yourself.
		(space controls createSlider: 0 max: 255 value: 100 step: 1) position: 20 @ 110; yourself.
		(space controls createInput: 'hello') position: 20 @ 160; yourself }.
space show.


"=== 2. Button: onChange ===
Expected: the button turns darker under the mouse. Each click writes 'clicked Hit me' in the Transcript."
| space button |
space := B5Space new.
button := space controls createButton: 'Hit me'.
button position: 20 @ 20.
button onChange: [ :event | Transcript show: 'clicked ', event value; cr ].
space addChild: button.
space show.


"=== 3. Slider: drives the size of a circle ===
Expected: a red circle. Click or drag on the slider and the circle grows and shrinks (20 to 200).
The thumb follows the mouse. The value is always a whole number (step 1)."
| space slider circle |
space := B5Space new.
circle := B5Circle new diameter: 80; fill: Color red; position: 300 @ 300; yourself.
slider := space controls createSlider: 20 max: 200 value: 80 step: 1.
slider position: 20 @ 20.
slider onChange: [ :event | circle diameter: event value ].
space addChildren: { circle. slider }.
space show.


"=== 4. Slider: range and step ===
Expected: a slider from 0 to 100 with a step of 25. The thumb only stops on 0, 25, 50, 75 and 100,
and the Transcript shows the value each time it jumps."
| space slider |
space := B5Space new.
slider := space controls createSlider: 0 max: 100 value: 50 step: 25.
slider position: 20 @ 20.
slider onChange: [ :event | Transcript show: 'value ', event value printString; cr ].
space addChild: slider.
space show.


"=== 5. Slider: background color ===
Expected: click or drag on the slider and the background goes from black (0) to white (255)."
| space slider |
space := B5Space new.
slider := space controls createSlider: 0 max: 255 value: 255 step: 1.
slider position: 20 @ 20.
slider onChange: [ :event | space background: (Color gray: event value / 255) ].
space addChild: slider.
space show.


"=== 6. Checkbox: shows and hides a shape ===
Expected: a blue square and a checked box. Each click on the box toggles it, and the square
disappears and appears."
| space box square |
space := B5Space new.
square := B5Square new fill: Color blue; position: 250 @ 250; extent: 100 @ 100; yourself.
box := space controls createCheckbox: 'visible' checked: true.
box position: 20 @ 20.
box onChange: [ :event |
	square visibility: (event value
			 ifTrue: [ BlVisibility visible ]
			 ifFalse: [ BlVisibility hidden ]) ].
space addChildren: { square. box }.
space show.


"=== 7. Input: type and read ===
Expected: click the field (the frame turns blue), type letters and use the backspace key.
The Transcript shows the whole text after each key."
| space input |
space := B5Space new.
input := space controls createInput: ''.
input position: 20 @ 20.
input onChange: [ :event | Transcript show: 'text: ', event value; cr ].
space addChild: input.
space show.


"=== 8. Value from code raises no event ===
Expected: one label. The slider moves to 200 by itself after 2 seconds (value:), and the Transcript stays silent
(no 'changed'), as in p5.js. Dragging the thumb then writes 'changed' lines."
| space slider |
space := B5Space new.
slider := space controls createSlider: 0 max: 255 value: 0 step: 1.
slider position: 20 @ 20.
slider onChange: [ :event | Transcript show: 'changed ', event value printString; cr ].
space addChild: slider.
space show.
[ (Delay forSeconds: 2) wait. slider value: 200 ] fork.


"=== 9. Several listeners, and a group ===
Expected: two sliders in a group. The big circle follows the first one (size) and the second one moves it
to the right. The group is moved as a whole with the shapes: a control is an element like the others."
| space group size position circle |
space := B5Space new.
circle := B5Circle new diameter: 60; fill: Color orange; position: 100 @ 300; yourself.
size := space controls createSlider: 20 max: 200 value: 60 step: 1.
position := space controls createSlider: 100 max: 500 value: 100 step: 1.
size position: 0 @ 0.
position position: 0 @ 40.
size onChange: [ :event | circle diameter: event value ].
position onChange: [ :event | circle position: event value @ 300 ].
group := B5Group with: { size. position }.
group translate: 20 @ 20.
space addChildren: { circle. group }.
space show.
