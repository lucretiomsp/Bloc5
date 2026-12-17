# Bloc5
A high-level visual arts API for [Bloc](https://github.com/pharo-graphics/Bloc), inspired by [Processing](https://processing.org/)/[p5.js](https://p5js.org/), designed to make interactive graphics and animations easy for artists and creative minds.

Install with:
```smalltalk
Metacello new
    baseline: 'Bloc5';
    repository: 'github://lucretiomsp/Bloc5:main/src';
    load.
```

Status


Implemented 2D shapes: Circle, Ellipse, Square, Rect, Triangle, Quad, Arc, Line, Point, Curve (Catmull-Rom), Text, Image.
Phase 2 shapes: RoundedRect, RegularPolygon, Star, Bezier (`pointAt:`/`tangentAt:`), Spline (`curveDetail:`), `B5StrokeCap`, `B5ShapeFactory`. See [docs/phases/phase-02-shapes.md](docs/phases/phase-02-shapes.md) and [ROADMAP.md](ROADMAP.md) and [docs/p5-coverage.md](docs/p5-coverage.md).
Phase 3 custom shapes: `B5ShapeBuilder` (`beginShape`/`vertex:`/`bezierVertex:control2:anchor:`/`splineVertex:`/`beginContour`/`endContour`/`endShape:`) answers a `B5CustomShape`. See [docs/phases/phase-03-custom-shapes.md](docs/phases/phase-03-custom-shapes.md).
Phase 5 text and image: `B5Text` (`textSize:`, `textFont:`, `textStyle:`, `textAlign:vertical:`, `textLeading:`, `textWrap:`, `textWidth:`, `at:size:` for a wrapping box) and `B5Image` (`imageMode` through `mode:`, `tint:`, `filter:`, `colorAt:`, `mask:`, `copy:of:to:`, `saveTo:`) with `B5ImageFilter` chains. See [docs/phases/phase-05-text-image.md](docs/phases/phase-05-text-image.md).
Phase 7 DOM controls: `space controls createButton:` / `createCheckbox:checked:` / `createSlider:max:value:step:` / `createInput:` build `B5Control` elements (plain Bloc elements) that raise a `B5ControlChanged` event (`onChange:`). See [docs/phases/phase-07-data-dom.md](docs/phases/phase-07-data-dom.md).
Phase 4 math: `B5Vector` (immutable `p5.Vector`), `B5RandomSource` (`B5UniformRandom`, `B5GaussianRandom`), `B5NoiseSource` (`B5PerlinNoise`), `constrainFrom:to:`, `lerpTo:amount:`, `smoothstepFrom:to:`. See [docs/phases/phase-04-math.md](docs/phases/phase-04-math.md).
Style and color (Phase 1): `noStroke`, `strokeJoin:`, `colorMode`, `B5Color`, `lerp:amount:`, `angleMode`, `shearX:`, `shearY:`, `applyMatrixA:b:c:d:e:f:`, radius and corners modes, `B5Group` (replaces push/pop), `B5Space>>background:` and `clear`. See [docs/phases/phase-01-style-color.md](docs/phases/phase-01-style-color.md).
Animation via B5Space>>drawAnimation:, configurable frame rate
3D (raylib + FFI) planned.


## Example: 3 shapes animating @ 30fps

```smalltalk
| space circle square triangle t |

space := B5Space new.
space frameRate: 30.

circle := B5Circle new
    position: 150 @ 300;
    diameter: 80;
    background: Color red.

square := B5Square new
    position: 400 @ 300;
    extent: 80 @ 80;
    background: Color blue.

triangle := B5Triangle new
    v1: 600 @ 260;
    v2: 680 @ 260;
    v3: 640 @ 340;
    background: Color green.

space root
    addChild: circle;
    addChild: square;
    addChild: triangle.

t := 0.

space drawAnimation: [
    t := t + 0.05.

    "circle bounces vertically"
    circle position: 150 @ (300 + (50 * t sin)).

    "square pulses in size"
    square extent: (80 + (20 * t sin)) asPoint.

    "triangle drifts right, wrapping at the edge"
    triangle
        v1: (triangle v1 + (2 @ 0));
        v2: (triangle v2 + (2 @ 0));
        v3: (triangle v3 + (2 @ 0))
].

space show.
```
