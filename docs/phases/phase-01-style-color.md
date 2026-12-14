# Phase 1 — Style and color

## Goal
Complete the drawing attributes of p5.js on shapes and on `B5Space`, with objects instead of flags: a style object, color modes, transformation commands, positioning modes and a group element that replaces `push`/`pop`.

## p5.js functions covered

| p5 | Bloc5 |
|---|---|
| `noStroke()` | `B5Shape>>noStroke` |
| `stroke()`, `strokeWeight()` | `stroke:`, `strokeWeight:` (now stored in `B5Style`) |
| `strokeJoin(MITER \| ROUND \| BEVEL)` | `strokeJoin:` with `B5StrokeJoin miter`, `round`, `bevel` (or `#miter`, `#round`, `#bevel`) |
| `fill()`, `noFill()` | `fill:` (accepts `Color` or `B5Color`), `noFill` |
| `colorMode(RGB \| HSB \| HSL, max…)` | `B5ColorMode rgb`, `hsb`, `hsl`, `maximum:`, `maxima:`; `B5Space>>colorMode:`, `B5Shape>>colorMode:` |
| `color()` | `B5ColorMode>>colorFirst:second:third:[alpha:]`, `colorGray:[alpha:]`; `B5Space>>colorFirst:second:third:[alpha:]`, `colorGray:` |
| `red()`, `green()`, `blue()`, `alpha()` | `B5Color>>red`, `green`, `blue`, `alpha` |
| `hue()`, `saturation()`, `brightness()`, `lightness()` | `B5Color>>hue`, `saturation`, `brightness`, `lightness` |
| `lerpColor()` | `B5Color>>lerp:amount:` |
| `rectMode(RADIUS)`, `ellipseMode(RADIUS)` | `mode: #radius` (`B5ModeRadius`) |
| `rectMode(CORNERS)`, `ellipseMode(CORNERS)` | `mode: #corners` (`B5ModeCorners`) |
| `rect(x, y, w, h)` in any mode | `B5Shape>>at:size:` |
| `angleMode(DEGREES \| RADIANS)` | `angleMode:` with `B5AngleMode degrees`, `radians` |
| `shearX()`, `shearY()` | `shearX:`, `shearY:` |
| `applyMatrix(a, b, c, d, e, f)` | `applyMatrixA:b:c:d:e:f:` |
| `translate()`, `rotate()`, `scale()`, `resetMatrix()` | same selectors, now backed by `B5Transformation` commands |
| `push()`, `pop()` | **not implemented by design**: `B5Group` |
| `background()` | `B5Space>>background:` |
| `clear()` | `B5Space>>clear` |

Not done in this phase, see "Known limits": `blendMode()`, `erase()`/`noErase()`, `smooth()`/`noSmooth()`.

## Classes added or changed

| Class | Pattern | Why |
|---|---|---|
| `B5Style` | Value object | One object holds fill, stroke, weight, join and color mode instead of loose instance variables. Each shape owns one, so there is no shared global state. `B5Space` owns one for its color mode |
| `B5StrokeJoin` (`B5MiterJoin`, `B5RoundJoin`, `B5BevelJoin`) | Strategy + Factory Method | The join configures the Bloc border builder itself, so no `ifTrue:` on a symbol. `named:` finds the subclass by name |
| `B5ColorMode` (`B5RGBMode`, `B5HSBMode`, `B5HSLMode`) | Strategy + Factory Method | Each color space owns its ranges and conversions. The mode builds `B5Color` objects and reads their channels |
| `B5Color` | Value object | A Pharo `Color` with its mode. Compared by value. Answers `asColor`, so Bloc API accepts it |
| `B5AngleMode` (`B5DegreesMode`, `B5RadiansMode`) | Strategy | Converts the unit of the user to the degrees Bloc uses |
| `B5Transformation` (`B5Translate`, `B5Rotate`, `B5Scale`, `B5ShearX`, `B5ShearY`, `B5ApplyMatrix`) | Command | Replaces the blocks stored in `transformations`. Commands can be listed, compared and tested |
| `B5TransformStack` | Command invoker | Keeps the commands in order, replays them on the Bloc transformation builder, `reset` is `resetMatrix` |
| `B5Transformable` (trait) | Trait | The transform API shared by `B5Shape` and `B5Group`, which have different superclasses |
| `B5Group` | Composite | A transparent parent element. A child inherits the transform of its parent and keeps its own style, which is what `push`/`pop` was used for |
| `B5Mode` (+ `B5ModeRadius`, `B5ModeCorners`) | Strategy + Template Method | `place:at:size:` fixes the steps (extent, then position). The subclasses redefine `extentAt:size:` and `anchorAt:size:` |
| `B5Shape` | — | Uses `B5Style` and the trait. `stroke:`, `strokeWeight:`, `strokeJoin:`, `noStroke` call `rebuildBorder` |
| `B5OpenShape`, `B5OpenPathStroke`, `B5Line`, `B5Curve` | — | `rebuildBorder` is redefined to also apply the cap. `B5Line` and `B5Curve` lost their copies of `stroke:` and `strokeWeight:` |
| `B5Space` | — | `background:`, `clear`, `colorMode`, color creation |
| `Symbol` (extension) | — | `asB5StrokeJoin`, so `strokeJoin:` accepts a symbol or a join without a type test |

## Class diagram
```mermaid
classDiagram
    BlElement <|-- B5Shape
    BlElement <|-- B5Group
    B5Shape <|-- B5OpenShape
    B5Shape o-- B5Style
    B5Shape o-- B5Mode
    B5Shape ..> B5Transformable : uses trait
    B5Group ..> B5Transformable : uses trait
    B5Group o-- B5Shape : children (Composite)
    B5Transformable o-- B5TransformStack
    B5Transformable o-- B5AngleMode
    B5TransformStack o-- B5Transformation
    B5Transformation <|-- B5Translate
    B5Transformation <|-- B5Rotate
    B5Transformation <|-- B5Scale
    B5Transformation <|-- B5ShearX
    B5Transformation <|-- B5ShearY
    B5Transformation <|-- B5ApplyMatrix
    B5AngleMode <|-- B5DegreesMode
    B5AngleMode <|-- B5RadiansMode
    B5Style o-- B5StrokeJoin
    B5Style o-- B5ColorMode
    B5StrokeJoin <|-- B5MiterJoin
    B5StrokeJoin <|-- B5RoundJoin
    B5StrokeJoin <|-- B5BevelJoin
    B5ColorMode <|-- B5RGBMode
    B5ColorMode <|-- B5HSBMode
    B5ColorMode <|-- B5HSLMode
    B5ColorMode ..> B5Color : creates
    B5Color o-- B5ColorMode
    B5Mode <|-- B5ModeCenter
    B5Mode <|-- B5ModeCorner
    B5ModeCenter <|-- B5ModeRadius
    B5ModeCorner <|-- B5ModeCorners
    BlSpace <|-- B5Space
    B5Space o-- B5Style
```

## Usage examples
All of them are in `B5StyleExamples` (tagged `<script:>`).

```smalltalk
"stroke join and noStroke"
B5Rect new strokeWeight: 10; stroke: Color red; strokeJoin: B5StrokeJoin round.
B5Rect new strokeWeight: 10; stroke: Color red; noStroke.

"colors, modes and lerpColor"
space := B5Space new.
space colorMode: B5ColorMode hsb.
orange := space colorFirst: 30 second: 90 third: 100.
orange hue.
(orange lerp: Color blue amount: 0.5) asColor.
B5Circle new fill: orange.

"angle mode, shear, matrix"
B5Rect new angleMode: B5AngleMode radians; rotate: Float pi / 4.
B5Rect new shearX: 20.
B5Rect new applyMatrixA: 1 b: 0 c: 0.5 d: 1 e: 0 f: 0.

"positioning modes"
B5Rect new mode: #corners; at: 50 @ 50 size: 250 @ 120.
B5Circle new mode: #radius; at: 400 @ 300 size: 60.

"group instead of push / pop"
group := B5Group with: { B5Rect new. B5Circle new }.
group rotate: 15.
space addChild: group.

"space level"
space background: Color black.
space clear.
```

## Tests
`B5StyleTests`, `B5ColorTests`, `B5TransformationTests`, `B5GroupTests`, and new cases in `B5ModesTests`. `B5RecordingBuilder` is a test double for the Bloc transformation builder. The whole `Bloc5` package ran green in Pharo 14 through the MCP server: 70 tests (25 before the phase, 45 added), and the 9 examples of `B5StyleExamples` were executed without error.

## Known limits and deferred items
- **`blendMode()`, `erase()`, `noErase()`**: not done. Bloc has no blend-mode property on an element, and Alexandrie's Cairo operators (`AeCairoContext>>operator:`) are not reachable from a Bloc element. A faithful version needs a renderer hook, so it goes with the `B5Renderer` Bridge of Phase 8. The `B5BlendMode` Strategy classes will be written then.
- **`smooth()`, `noSmooth()`**: not done, same reason (a renderer setting).
- **Color range and `B5Color`**: Pharo `Color` keeps 10 bits per channel, so a channel read back can differ from the value given by about 0.1 % (0.5 reads back as 0.5005 in a 0 to 1 mode). Compare with a tolerance.
- **Alpha** is read in the range of the mode, 255 in RGB and 1 in HSB/HSL, as in p5.js.
- **Default angle unit is DEGREES**, not RADIANS as in p5.js. It is the behaviour that `rotate:` already had.
- **Default stroke weight is 0**, not 1 as in p5.js: shapes had no border before, and this keeps them unchanged.
- **Stroke caps** still use symbols and `caseOf:` in `B5OpenPathStroke>>blCapSelector`. They become `B5StrokeCap` Strategy objects in Phase 2, with the other open shapes.
- **`B5Group`** is as big as a `B5Space`, transparent, and transforms turn around the top-left corner of the space. A pivot (`transformOrigin`) can come later.
- `rectMode`/`ellipseMode`/`imageMode` per image shape: `B5Image` gets its mode in Phase 5.
- The `fill:` of `B5Text` and `B5Image` is not routed through `B5Style` yet (they do not inherit from `B5Shape`).
- `mode:` still takes a symbol looked up in `ModesDictionary` (existing convention). `strokeJoin:` accepts symbols too, through `asB5StrokeJoin`.

## Decisions
- **`B5Style` stores state, the shape applies it to Bloc** (alternatives: a style that paints the element itself, rejected because it would couple the value object to Bloc; keeping loose `stroke`/`strokeWeight` variables, rejected because `B5Shape>>stroke` returned `nil` after `stroke:` and the border was the only record).
- **Angle mode lives in the `B5Transformable` trait**, not in `B5Style`, so `B5Group` can have it without owning a style. Alternative rejected: a style on `B5Group`, which has no fill or stroke.
- **Commands store degrees.** The shape converts once, when the command is created, so changing the angle mode later does not reinterpret old commands. Alternative rejected: store the raw angle and the mode in each command.
- **Channels are `first`/`second`/`third`** in the color API because their meaning depends on the mode. Alternative rejected: `red:green:blue:` plus `hue:saturation:brightness:` creators, which would duplicate the API per mode and ask the user to pick the one that matches the mode.
- **`B5ColorMode` is the factory of `B5Color`** so the value always carries the mode it was created in, and `lerp:amount:` keeps it.
- **`mode:` radius and corners are subclasses of center and corner** (`B5ModeRadius` is a `B5ModeCenter` with a doubled size). Alternative rejected: a flag on the mode.
- **`at:size:` with the "size" of corners mode being a corner**, instead of four separate selectors, because it mirrors `rect(x, y, w, h)` whose last two arguments change meaning with `rectMode`.
- **`clear` makes the root background transparent**, as `clear()` does in p5.js. `background:` is the way to paint it again.
- **No `push`/`pop`**: a `B5Group` is the Composite scope. Alternative rejected: a style and transform stack in `B5Space`, which is the global state the roadmap forbids.
