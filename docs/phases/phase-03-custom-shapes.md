# Phase 3 — Custom shapes

## Goal
Freeform drawing like the p5.js `beginShape()` … `endShape()`: free paths with curves, holes (contours), and the primitive kinds (points, lines, triangles, fans, strips, quads). It works with no sketch: a `B5ShapeBuilder` answers a normal shape that you add to a `B5Space` or a `B5Group`.

## p5.js functions covered

| p5 | Bloc5 |
|---|---|
| `beginShape()` | `B5ShapeBuilder>>beginShape` |
| `beginShape(kind)` | `beginShape: #points #lines #triangles #triangleFan #triangleStrip #quads #quadStrip` (or a `B5ShapeKind`) |
| `vertex(x, y)` | `vertex: x @ y` |
| `bezierVertex(x2, y2, x3, y3, x4, y4)` | `bezierVertex: c1 control2: c2 anchor: a` |
| `splineVertex(x, y)` | `splineVertex: x @ y` |
| `beginContour()` / `endContour()` | `beginContour` / `endContour` |
| `endShape()` / `endShape(CLOSE)` | `endShape` / `endShape: #close` |
| `curveDetail(n)` | `B5ShapeBuilder>>curveDetail:` |

`quadraticVertex` and `arcVertex` are not done.

## Classes added or changed

| Class | Pattern | Why |
|---|---|---|
| `B5ShapeBuilder` | Builder | Collects vertices between `beginShape` and `endShape` and makes the `B5CustomShape`. Forgets everything after `endShape`. Wrong order is an error |
| `B5Vertex` (`B5PointVertex`, `B5SplineVertex`, `B5BezierVertex`) | Visitor (elements), Value object | The parts. Each only dispatches to the visitor (`acceptVisitor:`) |
| `B5PathSampler` | Visitor | Turns vertices into points: a bezier vertex is `curveDetail` points of a `B5CubicBezier`, a run of spline vertices is a Catmull-Rom curve (the same `B5CubicBezier class>>catmullRomAt:through:` as `B5Spline`) |
| `B5ShapeKind` (`B5PathKind`, `B5PrimitiveKind` and its `B5PointsKind`, `B5LinesKind`, `B5TrianglesKind`, `B5TriangleFanKind`, `B5TriangleStripKind`, `B5QuadsKind`, `B5QuadStripKind`) | Strategy, Factory Method (`named:`), Template Method (`B5PrimitiveKind`) | What the vertices mean. `B5PrimitiveKind>>subpathsFrom:ending:` fixes the steps, subclasses only cut the points into groups |
| `B5ShapeEnding` (`B5OpenEnding`, `B5CloseEnding`) | Strategy | `endShape` vs `endShape(CLOSE)` with no `ifTrue:` on a flag. `Symbol>>asB5ShapeEnding` and `asB5ShapeKind` are the double dispatch for symbols |
| `B5Subpath` | Value object | One piece of the path: points, open or closed, `signedArea`, `reversed`, `drawOn:` |
| `B5PathGeometry` | — | `BlElementVectorGeometry` for a list of subpaths (Bloc has no geometry for several separate pieces). One Cairo path, so holes are done by the winding direction |
| `B5CustomShape` | — | A `B5OpenShape` (stroke, `strokeCap:`) holding the subpaths. In `B5ShapeFactory` as `#customShape` |
| `B5CubicBezier class>>catmullRomAt:through:` | — | Shared by `B5Spline` and the sampler |

## Class diagram
```mermaid
classDiagram
    B5ShapeBuilder o-- B5Vertex : collects
    B5ShapeBuilder o-- B5ShapeKind
    B5ShapeBuilder ..> B5PathSampler : samples with
    B5ShapeBuilder ..> B5ShapeEnding
    B5ShapeBuilder ..> B5CustomShape : creates
    B5Vertex <|-- B5PointVertex
    B5PointVertex <|-- B5SplineVertex
    B5Vertex <|-- B5BezierVertex
    B5Vertex ..> B5PathSampler : acceptVisitor
    B5ShapeKind <|-- B5PathKind
    B5ShapeKind <|-- B5PrimitiveKind
    B5PrimitiveKind <|-- B5PointsKind
    B5PrimitiveKind <|-- B5LinesKind
    B5PrimitiveKind <|-- B5TrianglesKind
    B5PrimitiveKind <|-- B5TriangleFanKind
    B5PrimitiveKind <|-- B5TriangleStripKind
    B5PrimitiveKind <|-- B5QuadsKind
    B5PrimitiveKind <|-- B5QuadStripKind
    B5ShapeEnding <|-- B5OpenEnding
    B5ShapeEnding <|-- B5CloseEnding
    B5ShapeKind ..> B5Subpath : makes
    B5OpenShape <|-- B5CustomShape
    B5CustomShape o-- B5Subpath
    B5CustomShape ..> B5PathGeometry
```

## Usage examples
All of them are in `B5CustomShapesExamples` (`<script:>`).

```smalltalk
"a free closed shape"
| builder shape |
builder := B5ShapeBuilder new.
builder beginShape.
builder vertex: 50 @ 50; vertex: 150 @ 50; vertex: 100 @ 150.
shape := builder endShape: #close.
shape fill: Color green.

"a frame with a hole"
builder beginShape.
builder vertex: 50 @ 50; vertex: 350 @ 50; vertex: 350 @ 250; vertex: 50 @ 250.
builder beginContour.
builder vertex: 120 @ 100; vertex: 280 @ 100; vertex: 280 @ 200; vertex: 120 @ 200.
builder endContour.
builder endShape: #close.

"a kind"
builder beginShape: #triangleFan.
```

## Tests
`B5CustomShapeTests` (28 tests): builder order and errors, every kind, endings, contours (including a render test that the hole stays empty), bezier and spline vertices, `B5Subpath`, vertices as values, `B5PathGeometry` hit test, factory. The whole `Bloc5` package ran green in Pharo 14 through the MCP server: 123 tests (95 before the phase).

## Known limits and deferred items
- **Vertices are in the coordinates of the parent**, like p5.js on the canvas: the shape sits at `0@0` and is as big as its points. `mode:` and `at:size:` do not apply.
- **Not filled by default**: a custom shape has a black stroke of 2 and no fill. p5.js fills white. Call `fill:`.
- **Curves are polylines**: bezier and spline vertices are sampled `curveDetail` times (20 by default).
- **Holes depend on the winding direction.** The builder reverses a contour that goes the same way as the outline. Self-intersecting outlines follow the non-zero winding rule.
- **`B5PointsKind` sets a round cap** on the shape, because Bloc draws a zero-length segment only with a round cap. Changing the cap afterwards hides the points.
- `quadraticVertex`, `arcVertex` and `curveTightness` are not done.
- The builder is not on `B5Space` or `B5Group` yet; a later phase (or `B5Sketch`) can own one.

## Decisions
- **Builder, not a stateful shape**: `beginShape` on the shape itself would mix the building state with the drawing state. The builder is thrown away or reused, and the product is an ordinary shape.
- **Visitor for the vertices** so a new vertex kind (quadratic, arc) is a new class plus one method, with no `isKindOf:` chain.
- **Strategies for the kind and the ending** as in `B5StrokeCap`: the symbol is converted once at the edge (`asB5ShapeKind`), then it is an object.
- **A new `B5PathGeometry`** because Bloc has no geometry made of several subpaths. Alternative rejected: one element per triangle/contour in a `B5Group`, which would break fill and stroke of a shape as a whole.
- **`B5CustomShape < B5OpenShape`** to reuse `strokeCap:` and `buildOpenPathBorder`, even if it can be filled.
