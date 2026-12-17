# Phase 7 — DOM controls (reduced scope)

## Goal
Give Bloc5 the p5.js DOM controls: `createButton`, `createCheckbox`, `createSlider` and `createInput`. They are plain Bloc elements, so you add one to a space like any shape, place it with `position:`, give it an `extent:`, and listen to it the Bloc way. Nothing here needs a sketch.

![The four controls](phase-07-controls.png)

The roadmap gave Phase 7 a wide scope (data loading, saving, time, number formatting, storage, DOM). **Only the DOM controls were chosen.** The rest is deferred, see "Known limits and deferred items".

Phase 6 (events) was skipped on purpose: Bloc5 stays loyal to the Bloc event API (`BlMouseDownEvent`, `BlKeyDownEvent`, `addEventHandlerOn:do:`), so there are no p5.js named handlers. The controls follow the same rule: a control raises a Bloc event, and there is no `slider.input(callback)`.

## p5.js functions covered

| p5 | Bloc5 |
|---|---|
| `createButton(label)` | `space controls createButton: 'Clear'` |
| `createCheckbox(label, checked)` | `space controls createCheckbox: 'show' checked: true` |
| `createSlider(min, max, value, step)` | `space controls createSlider: 0 max: 255 value: 100 step: 1` |
| `createInput(text)` | `space controls createInput: 'hello'` |
| `createP(text)` | nothing new: use the `B5Text` you already have |
| `elt.value()` | `value` |
| `elt.value(v)` | `value:` (raises no event, as in p5.js) |
| `checkbox.checked()`, `checked(b)` | `checked`, `checked:` |
| `elt.position(x, y)` | `position:` (the Bloc one, `position: 20 @ 30`) |
| `elt.size(w, h)` | `extent:` (the Bloc one, `extent: 120 @ 30`) |
| `elt.input(fn)`, `elt.changed(fn)`, `button.mousePressed(fn)` | `onChange:`, or `addEventHandlerOn: B5ControlChanged do:` |
| `elt.remove()` | `removeFromParent` (the Bloc one) |

## Usage

```smalltalk
| space slider button box input circle |
space := B5Space new.
circle := B5Circle new diameter: 80; fill: Color red; at: 300 @ 300.
space addChild: circle.

slider := space controls createSlider: 20 max: 200 value: 80 step: 1.
slider position: 20 @ 20.
slider onChange: [ :event | circle diameter: event value ].

button := space controls createButton: 'Blue'.
button position: 20 @ 60.
button onChange: [ circle fill: Color blue ].

box := space controls createCheckbox: 'visible' checked: true.
box position: 20 @ 100.
box addEventHandlerOn: B5ControlChanged do: [ :event | circle visibility: (event value ifTrue: [ BlVisibility visible ] ifFalse: [ BlVisibility hidden ]) ].

input := space controls createInput: 'hello'.
input position: 20 @ 140.

space addChildren: { slider. button. box. input }.
space show.
```

`docs/phases/phase-07-playground.st` has one block per control, with what to expect.

## Classes added

| Class | Pattern | Why |
|---|---|---|
| `B5Control` | Template Method | The parent of the controls and a `BlElement`. `initialize` runs `buildView` (children and handlers, once) then `refreshView` (show the value, every time it changes). Subclasses fill the hooks `defaultValue`, `normalize:`, `buildView`, `refreshView` |
| `B5Button` | — | The value is the label. A click raises the change event. Lights up under the mouse |
| `B5Checkbox` | — | A Boolean value. A click toggles it. `label`, `checked`, `checked:` |
| `B5Slider` | — | A number between `min` and `max`, on a multiple of `step`. A click or a drag moves it. `min:max:step:` changes the range. `valueAtX:` turns a mouse position into a value |
| `B5Input` | — | A String value. A click gives the focus, typing adds letters, the backspace key removes the last one. Each edit raises the change event |
| `B5ControlChanged` | Observer (through Bloc events) | The one event a control raises. It knows its `control` and its `value` |
| `B5ControlFactory` | Factory | `space controls` answers one. It builds a control and does not add it, so `B5Space` does not get a `createXxx:` method for each control |

`B5Space>>controls` is the only change to an existing class (a new instance variable and the accessor).

## Two ways to change a value
- `value:` is a change made **from code**. It shows the new value and raises nothing.
- `changeTo:` is a change made **by the user** (the mouse and keyboard handlers call it). It shows the value and raises `B5ControlChanged`, but only if the value really changed.

So a slider dragged to where it already is raises nothing, and `slider value: 7` does not call your `onChange:` handler. This is the p5.js behaviour, and it avoids loops when a handler sets another control.

Every handler is thin: it calls a public message (`click`, `toggle`, `slideToX:`, `type:`, `backspace`). These are also how the tests, and you, make a change from code.

## Decisions
- **Plain Bloc elements, not Toplo.** Toplo is in the image, but it has no slider and would add a dependency to `BaselineOfBloc5`. All four controls are built from `BlElement`, `BlTextElement` and geometry, so they need nothing else.
- **No p5.js callbacks.** Rejected: `slider input: [ ... ]` stored in a variable and called by the control. A Bloc event is dispatched by the same machinery as every other event, can have several listeners, and can be removed. `onChange:` is only a shortcut, like `onMouseDown:` in `B5EventHandler`.
- **A factory behind `space controls`.** Rejected: `createSlider:...` directly on `B5Space` (the space would grow a method per control). Also rejected: no factory at all (`B5Slider min: ...` works too, and stays available, but the factory keeps the p5.js names and one place to extend).
- **The control does not add itself to the space.** The same rule as the shapes: you call `addChild:`, so a control can also live inside a `B5Group` or any Bloc element.
- **`position:` and `extent:` are Bloc's.** `size:` is deprecated in Bloc, so it is not used.
- **A `B5Button` value is its label,** so `value`, `value:` and the factory keep one rule for every control. A click raises the event but changes no value.

## Known limits and deferred items
- **Deferred from the roadmap:** `loadJSON`, `loadStrings`, `loadTable`, `loadXML`, `saveStrings`, `saveJSON`, `saveTable`, `storeItem`/`getItem`, `day`/`hour`/…, `nf`/`nfc`/`nfp`/`nfs`, `print`, and `saveCanvas`/`saveGif`. Not started, and not planned until asked for.
- **Not done:** `createSelect`, `createRadio`, `createColorPicker`, `createFileInput`, `createImg`, `createDiv`, `createA`. They would be new subclasses of `B5Control`.
- **`B5Input` is small.** Only the end of the text is edited: no cursor movement, no selection, no copy and paste, no IME, no password mode.
- **Fixed looks.** The size of a slider is 180 pixels (`B5Slider class>>width`). Use `extent:` on the other controls, but a slider's track is computed from the class width, so resizing a slider is not supported yet.
- **No keyboard use** of the slider and checkbox (arrow keys, space bar).
- **No disabled state** (`elt.attribute('disabled')`).

## Tests
`B5ControlTests`, 20 tests: every control's value rules (the slider clamps and snaps, the checkbox answers a Boolean, the input ignores control characters), that user changes raise `B5ControlChanged` once and code changes raise nothing, the real Bloc events (`BlClickEvent`, `BlMouseDownEvent`, `BlTextInputEvent`, `BlKeyDownEvent`), the factory, adding to a `B5Space`, and a render of each control with `exportAsForm`. The suite is at 251 tests, all green.
