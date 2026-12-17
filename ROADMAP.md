# Bloc5 → p5.js parity roadmap

Goal: every p5.js feature (reference v2.x: ~370 global functions plus `p5.Vector`, `p5.Image`, `p5.Color`, `p5.Font`) available in Bloc5, designed in the style of the existing shapes.

## Guiding principles (the author's practice, mandatory)

1. **Be very OOP.** Model every p5 concept as a class with responsibilities, state and polymorphic behaviour. p5.js is a bag of global functions. Do not port it function by function. Each function becomes a message to an object: a shape, the sketch, a style, a color, a vector, a renderer.
2. **Avoid functional / JS-style code.**
   - No big blocks passed around as callbacks where an object with a role would do. Prefer a subclass or a collaborator object to a closure.
   - No `ifTrue:` / `caseOf:` chains on symbols or flags. Use polymorphism.
   - No global state or class-side singletons holding sketch state. State lives in objects.
   - No utility "function" classes with class-side helpers that take everything as arguments. Put the behaviour on the object that owns the data.
   - Blocks are fine for Smalltalk idioms (`do:`, `collect:`, `detect:`) and for event handlers that the existing API already takes.
3. **Use design patterns wherever they fit**, and name them in the class comment. The planned mapping is in the table below.
4. **Document every phase.** A phase is not done until its documentation is written (see "Documentation rule").
5. Keep the existing conventions below. Extend them, don't replace them.

### Design pattern map

| p5 concept | Pattern | Bloc5 design |
|---|---|---|
| `rectMode`, `ellipseMode`, `imageMode`, `angleMode`, `colorMode`, `textAlign`, `strokeCap`, `strokeJoin`, `blendMode` | **Strategy** (already used for modes) | One abstract class per axis (`B5Mode`, `B5AngleMode`, `B5ColorMode`, `B5StrokeJoin`, `B5BlendMode`…), one subclass per value, each registered with its owner |
| `push` / `pop` (**not implemented, by design**) | **Composite** (Bloc's own element tree) | Style and transform scope comes from Bloc children: a child inherits its parent's transform and clipping, and keeps its own style. To scope a style or transform, put shapes in a parent element (a `B5Group`), as Bloc does. No state stack |
| fill, stroke, weight, cap, join, tint, font, modes together | **Value object / Composite** | `B5Style` holds the drawing state. Shapes and `B5Space` each own one |
| `translate`, `rotate`, `scale`, `shear`, `applyMatrix` | **Command + Composite** | `B5Transformation` subclasses (`B5Translate`, `B5Rotate`…) in a `B5TransformStack` per shape, replacing the blocks in `transformations` |
| `setup` / `draw` / `loop` / `noLoop` / `redraw` | **Template Method + State** | (Phase 9, optional) `B5Sketch` defines the `setup` and `draw` hooks and the frame cycle. `B5LoopState` has `B5Looping` and `B5Stopped` subclasses |
| mouse, key, touch, window events | **Observer** (extend `B5EventHandler`) | An event dispatcher object notifies registered listeners. `B5Space` and shapes are the targets; a later sketch is one more listener |
| `beginShape` … `endShape`, custom shapes, contours | **Builder** | `B5ShapeBuilder` collects `B5Vertex` objects and produces a shape |
| vertices of different kinds (corner, bezier, spline) | **Composite + Visitor** | `B5Vertex` subclasses. A `B5PathVisitor` turns them into Bloc path segments |
| creating shapes from kind, `createCanvas`, `createGraphics` | **Factory Method / Abstract Factory** | `B5ShapeFactory`, `B5RendererFactory` |
| `random`, `noise`, `randomGaussian` | **Strategy + Singleton-free generator objects** | `B5RandomSource` and `B5NoiseSource` objects (seedable), owned by the space or passed explicitly (a later sketch may own them), with Strategy subclasses (uniform, gaussian, perlin) |
| `p5.Vector` | **Value object** | `B5Vector`, immutable operations returning new vectors |
| `color()`, `lerpColor`, `colorMode` | **Value object + Strategy** | `B5Color` wraps a color and its `B5ColorMode` |
| `filter`, `tint`, `blend`, `mask`, image filters | **Decorator / Chain of Responsibility** | `B5ImageFilter` subclasses that can be chained |
| `text*` functions | **Strategy + Flyweight** | `B5TextStyle`, `B5TextAlign`, shared `B5FontCache` |
| `createButton`, `createSlider`, … | **Adapter + Factory** | `B5Control` adapters wrapping Bloc widgets, created by a factory |
| `loadJSON`, `loadTable`, `saveCanvas`… | **Strategy + Adapter** | `B5Loader` and `B5Saver` subclasses per format, wrapping Pharo's own readers and writers |
| 2D vs 3D vs off-screen drawing | **Bridge** | `B5Renderer` abstraction with `B5BlocRenderer` and a later `B5RaylibRenderer` |
| p5 global `p5` instance | **Facade** | `B5Sketch` (Phase 9, optional) is the single entry point that delegates to collaborators |

## Documentation rule (every phase)

Each phase ends with these documents, and the phase is not done without them:

1. **Phase doc** `docs/phases/phase-NN-<name>.md` with these sections:
   - Goal.
   - p5.js functions covered. List each p5 name and the Bloc5 selector or class that replaces it.
   - Classes added or changed, with the design pattern used and why.
   - Class diagram (Mermaid).
   - Usage examples.
   - Known limits and deferred items.
   - Decisions, with alternatives rejected.
2. **Class comments** on every new class: purpose, pattern, "a la p5js" mapping, a usage snippet. **Method comments** on every public selector, naming the p5 function it mirrors.
3. **Examples** in a `B5…Examples` class, tagged `<script:>`.
4. **Tests** in a `B5<Thing>Tests` class.
5. **README** status list and **this file's checklist** updated.
6. **`docs/p5-coverage.md`**: one row per p5 function, with status (done, partial, planned, won't do) and the Bloc5 equivalent, updated at the end of each phase.

## Design conventions (follow these for every feature)

- Classes are `B5<P5Name>` in package `Bloc5`, in the matching tag (`Shapes`, `Modes`, `Traits`, `Space`, `Tests`, `Examples`). The class comment says "a la p5js".
- Closed shapes subclass `B5Shape` (a `BlElement`). `initialize` does `super initialize` and then a cascade: `geometry: Bl…Geometry new; extent: …; background: Color black; position: B5Space centerCoordinates`.
- Vertex shapes (`B5Triangle`, `B5Quad`) keep one instance variable per vertex, and each setter rebuilds the geometry.
- Open paths subclass `B5OpenShape` and implement `refreshGeometry` as `self geometry: …. self buildOpenPathBorder`. They override `stroke:` and `strokeWeight:` to rebuild the border.
- Setters use p5 names as keyword messages (`fill:`, `noFill`, `stroke:`, `strokeWeight:`, `strokeCap:`) and are cascade-friendly.
- Class-side constructors: `from:to:`, `points:`, `p1:p2:p3:p4:`, `string:at:`.
- A new positioning mode is a `B5Mode` subclass registered in `B5Shape class>>setModes`.
- Transforms push onto `transformations`, and `updateTransform` replays them.
- Events come from the `B5EventHandler` trait.
- Animation: `B5Space>>drawAnimation:` then `show`.
- Every feature gets:
  1. a class or selector with the p5 name;
  2. an example method with `<script:>` in a `B5…Examples` class;
  3. a `B5<Thing>Tests` test class;
  4. a README status line, updated only when it is implemented.

## Current status vs p5.js

| p5 area | Have | Missing |
|---|---|---|
| 2D primitives | circle, ellipse, rect, square, triangle, quad, arc, line, point | rounded rect, regular polygon, star (both in README, not coded) |
| Attributes | `fill:`, `noFill`, `stroke:`, `strokeWeight:`, `strokeCap:` (open shapes), center/corner modes | `noStroke`, `strokeJoin`, radius/corners modes, `smooth`/`noSmooth` |
| Curves | Catmull-Rom `B5Curve` | true `bezier`, `bezierPoint`/`bezierTangent`, `spline`, `curveDetail` |
| Custom shapes | none | `beginShape`/`vertex`/`endShape`/`close`, `bezierVertex`, `splineVertex`, `beginContour`/`endContour` |
| Color | Pharo `Color`, element `background:` | `color()`, `colorMode`, channel readers, `lerpColor`, `blendMode`, `erase`, space-level `background:`/`clear` |
| Transform | `translate:`, `rotate:`, `scale:`, `resetMatrix` per shape | `shearX`/`shearY`, `applyMatrix`, `angleMode` |
| Structure | `drawAnimation:`, `frameRate:` | `setup`/`draw` split, `loop`/`noLoop`/`redraw`/`isLooping`, `frameCount`, `deltaTime`, `millis`, `createCanvas`/`resizeCanvas`, `createGraphics` |
| Events | per-shape mouse and key handlers, `mouseX`/`mouseY` | space-level handlers, `pmouseX`, `mouseButton`, `mouseIsPressed`, `key`/`keyCode`/`keyIsPressed`/`keyIsDown`, `windowResized`, touch |
| Math | `map:`, `norm:`, hit test | `random*`, `noise*`, `constrain`, `dist`, `lerp`, `mag`, `smoothstep`, a `p5.Vector` equivalent |
| Typography | `B5Text` with `textAlign`, `textStyle`, `textWidth`, `textLeading`, `textWrap`, `textBounds` (Phase 5) | `loadFont`, outline of the glyphs |
| Image | `B5Image` with `imageMode`, `tint`, `colorAt:`, `filter`, `copy`, `mask`, `saveTo:` (Phase 5) | `blend`, `loadPixels`/`pixels`, `saveCanvas`, `saveGif` |
| I/O, data, time | none | `loadJSON/Strings/Table/XML`, `save*`, `storeItem`/`getItem`, `day`/`hour`/…, `nf*`, `print` |
| DOM | none | `createButton`/`Slider`/`Input`/`Checkbox`… as Bloc widget wrappers |
| 3D / WebGL | none | `box`, `sphere`, lights, `camera`, shaders, models (raylib FFI planned) |

## Known bugs to fix first (Phase 0)

- `B5Line>>endPoint:` shows `Object inform:` on every call.
- One-argument `Point>>isHitAt:` does not return its result.
- `B5Curve>>refreshGeometry` overwrites the stroke with blue and weight 3 on every call.
- `B5Text>>fontSize:` hard-codes an orange foreground.
- `B5Point` declares an instance variable `position` that shadows `BlElement>>position`.
- `B5ImageTests>>testFromFile` uses a hard-coded path. `B5ShapesTests>>testB5RectCreation` compares a geometry with itself. `B5StrokeCapTests>>testDefaultCapIsRound` asserts `#square`.
- README lists RegularPolygon, Bezier, Star, RoundedRect and Spline, but none exist as classes.

## Phase order

The sketch lifecycle (`B5Sketch`: `setup`/`draw`, `createCanvas:`, `loop`/`noLoop`, global-style `mouseX`, `key`) is **the last phase and optional**: it only happens if you decide to. Every earlier phase must therefore work on the existing `B5Space` and the shapes themselves, with no dependency on `B5Sketch`.

Consequences for the design:

- Drawing state (`B5Style`, transform stack) is owned by the shape and by `B5Space`, not by a sketch object.
- There is **no `push`/`pop`**. Scoping follows Bloc's children behaviour: grouping shapes under a parent element scopes transform and clipping, and each shape keeps its own style.
- Frame data (`frameCount`, `deltaTime`, `millis`) and mouse/key state live on `B5Space`.
- Random, noise and vector objects are plain collaborators. They are created and passed explicitly, so a sketch can own them later.
- Event Observer (Phase 6) targets shapes and `B5Space`. A later `B5Sketch` just registers as one more listener.
- When `B5Sketch` arrives, it is a Facade over these existing objects, so it adds no new core behaviour.

## Timeline (one developer, part-time)

| Phase | When | Goal | Deliverables |
|---|---|---|---|
| 0. Stabilize | Week 1 | Clean base | Fix the bugs above. Make tests portable. Align README with the code. |
| 1. Style and color | Weeks 2–3 | Complete attributes | `noStroke`, `strokeJoin`, `colorMode`, `color:`, channel readers, `lerpColor`, `blendMode`, `erase`. Radius/corners modes. `angleMode`, `shearX`/`shearY`, `applyMatrix`. A `B5Group` parent element (Composite) replaces `push`/`pop`. Space-level `background:` and `clear`. |
| 2. Missing 2D shapes | Weeks 4–5 | Finish primitives | `B5RoundedRect` (or `radii:` on `B5Rect`), `B5RegularPolygon`, `B5Star`, true `B5Bezier` with `bezierPoint`/`bezierTangent`, `B5Spline`, `curveDetail`. |
| 3. Custom shapes | Weeks 6–7 | Freeform drawing | `B5ShapeBuilder`: `beginShape` with a kind (points, lines, triangles, strip, fan, quads), `vertex:`, `bezierVertex:`, `splineVertex:`, `beginContour`/`endContour`, `endShape: #close`. Built on Bloc path geometry. |
| 4. Math and random | Week 8 | Numeric toolkit | `random`, `randomSeed`, `randomGaussian`, `noise`/`noiseSeed`/`noiseDetail`, `constrain`, `dist`, `lerp`, `mag`, `smoothstep`, `degrees`/`radians`. `B5Vector` with the 31 `p5.Vector` operations and `createVector`. |
| 5. Text and image | Weeks 9–11 | Content | `textAlign`, `textStyle`, `textWidth`, `textLeading`, `textWrap`, `textBounds`, `loadFont`. `image:`, `imageMode`, `tint`, pixel access, `filter`, `blend`, `copy`, `mask`, `saveCanvas`, `saveGif`. |
| 6. Events | Week 12 | p5 event parity | On shapes and `B5Space`: `mousePressed`/`mouseReleased`/`mouseClicked`/`doubleClicked`/`mouseMoved`/`mouseDragged`/`mouseWheel`, `keyPressed`/`keyReleased`/`keyTyped`, `keyIsDown`, `pmouseX`/`pmouseY`, `mouseButton`, `mouseIsPressed`, `key`/`keyCode`, `windowResized`, touch, `cursor`/`noCursor`. `frameCount`, `deltaTime`, `millis` on `B5Space`. |
| 7. Data, time, DOM | Weeks 13–14 | Peripherals | `loadJSON`/`loadStrings`/`loadTable`/`loadXML`, `save*`, `storeItem`/`getItem`, `day`/`hour`/…, `nf*`, `print`. `createButton`/`Slider`/`Input`/`Checkbox` as Bloc widget wrappers. |
| 8. Off-screen and 3D (optional) | Weeks 15+ | Stretch | `createGraphics` and a framebuffer. Then Bloc-based 2.5D or the planned raylib FFI: `box`, `sphere`, `cone`, `cylinder`, `torus`, lights, `camera`, `perspective`, `ortho`, `loadModel`. Shaders last. |
| 9. Sketch lifecycle (last, optional) | Only if decided | Feel like p5 | `B5Sketch` Facade with `setup`/`draw` hooks (Template Method), `B5LoopState` (`loop`/`noLoop`/`redraw`/`isLooping`), `createCanvas:`/`resizeCanvas:`, global-style access to mouse, key and frame data, delegating to the objects built in Phases 1–8. |

## Phase checklist

A phase is ticked only when its code, tests, examples **and** documentation (see "Documentation rule") are all done.

- [x] 0 Stabilize — doc: `docs/phases/phase-00-stabilize.md`
- [x] 1 Style and color (Strategy, Value object, Command, Composite) — doc: `phase-01-style-color.md` (`blendMode`, `erase`, `smooth` moved to Phase 8, see the doc)
- [x] 2 Missing 2D shapes (Factory, Strategy, Template Method) — doc: `phase-02-shapes.md`
- [x] 3 Custom shapes (Builder, Composite, Visitor) — doc: `phase-03-custom-shapes.md`
- [x] 4 Math and random (Value object, Strategy) — doc: `phase-04-math.md`
- [x] 5 Text and image (Strategy, Decorator, Value object) — doc: `phase-05-text-image.md` (`loadFont`, `blend`, `loadPixels` and the outline of text moved out, see the doc)
- [~] 6 Events (Observer) — skipped on purpose: Bloc5 stays loyal to the Bloc event API (no p5.js named handlers). The mapping is in `phase-07-data-dom.md` and `p5-coverage.md`. `frameCount`/`deltaTime`/`millis`, `mouseX`-style state and `cursor` are not done
- [x] 7 DOM controls only (Template Method, Factory, Observer) — doc: `phase-07-data-dom.md` (data loading, saving, storage, time, `nf*` and `print` were not chosen and are deferred, see the doc)
- [ ] 8 Off-screen and 3D, optional (Bridge) — doc: `phase-08-offscreen-3d.md`
- [ ] 9 Sketch lifecycle, last and optional (Template Method, State, Facade) — doc: `phase-09-sketch.md`
