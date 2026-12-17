# Phase 2 — Missing 2D shapes

## Goal
Finish the 2D primitives of p5.js: rounded rectangle, regular polygon, star, true Bezier with `bezierPoint`/`bezierTangent`, spline with `curveDetail`, and the stroke caps as objects. Everything works on `B5Space` and on the shapes themselves, with no sketch.

## p5.js functions covered

| p5 | Bloc5 |
|---|---|
| `rect(x, y, w, h, r)` | `B5RoundedRect>>cornerRadius:` |
| `rect(x, y, w, h, tl, tr, br, bl)` | `B5RoundedRect>>topLeft:topRight:bottomRight:bottomLeft:` |
| polygon / star (the `beginShape` loops of the p5 examples) | `B5RegularPolygon sides:radius:`, `B5Star points:outerRadius:innerRadius:` |
| `bezier(x1, y1, …, x4, y4)` | `B5Bezier anchor1:control1:control2:anchor2:` |
| `bezierPoint(a, b, c, d, t)` | `B5CubicBezier>>pointAt:` (numbers or points), `B5Bezier>>pointAt:` |
| `bezierTangent(a, b, c, d, t)` | `B5CubicBezier>>tangentAt:`, `B5Bezier>>tangentAt:` |
| `spline(…)` (Catmull-Rom through any number of points) | `B5Spline points:` |
| `curveDetail(n)` | `B5Spline>>curveDetail:` |
| `strokeCap(ROUND \| SQUARE \| PROJECT)` | `strokeCap:` with `B5StrokeCap round`, `square`, `project` (or the symbols) |

`curve()` stays as `B5Curve` (four points, one segment). `curveTightness()` is not done.

## Classes added or changed

| Class | Pattern | Why |
|---|---|---|
| `B5StrokeCap` (`B5RoundCap`, `B5SquareCap`, `B5ProjectCap`) | Strategy + Factory Method | Replaces the `caseOf:` on a symbol in `B5OpenPathStroke>>blCapSelector` that Phase 1 left. Each cap configures the Bloc border builder. `named:` finds the subclass of a symbol, `Symbol>>asB5StrokeCap` is the double dispatch |
| `B5CubicBezier` | Value object | Four values (numbers or points). Knows `pointAt:`, `tangentAt:`, `pointsCount:` and the Catmull-Rom segment (`catmullRomFrom:through:to:next:`). Knows nothing about Bloc |
| `B5Bezier` | — (open shape) | Owns one `B5CubicBezier`, builds `BlBezierCurveGeometry` |
| `B5Spline` | — (open shape) | A list of points, one `B5CubicBezier` per segment, sampled `curveDetail` times into `BlPolylineGeometry` |
| `B5RadialShape` (`B5RegularPolygon`, `B5Star`) | Template Method | `refreshGeometry` fixes the steps (vertices on a circle, extent, polygon). Subclasses answer `vertexCount`, `radiusAt:`, `outerRadius` |
| `B5RoundedRect` | Inheritance | A `B5Rect` with `BlCornerRadii`, so it keeps all the positioning modes |
| `B5ShapeFactory` | Simple Factory | `named: #star` finds the concrete subclass of `B5Shape` by `kindName`. No list to maintain |
| `B5Shape class` | — | `kindName` and `isAbstractShape` |
| `B5OpenShape`, `B5OpenPathStroke` | — | Hold a `B5StrokeCap` instead of a symbol. `blCapSelector` is gone |
| `B5RecordingBuilder` | Test double | Also records unary messages (`capRound`, …) |

## Class diagram
```mermaid
classDiagram
    B5Shape <|-- B5RadialShape
    B5RadialShape <|-- B5RegularPolygon
    B5RadialShape <|-- B5Star
    B5Shape <|-- B5Rect
    B5Rect <|-- B5RoundedRect
    B5Shape <|-- B5OpenShape
    B5OpenShape <|-- B5Bezier
    B5OpenShape <|-- B5Spline
    B5OpenShape o-- B5StrokeCap
    B5StrokeCap <|-- B5RoundCap
    B5StrokeCap <|-- B5SquareCap
    B5StrokeCap <|-- B5ProjectCap
    B5Bezier o-- B5CubicBezier
    B5Spline ..> B5CubicBezier : one per segment
    B5ShapeFactory ..> B5Shape : creates by kindName
```

## Usage examples
All of them are in `B5CurvesExamples` (`<script:>`). For a walk through every feature, paste the blocks of [phase-02-playground.st](phase-02-playground.st) in a Playground one at a time: each says what you should see.

```smalltalk
"rounded rectangle"
B5RoundedRect new cornerRadius: 20.
B5RoundedRect new topLeft: 0 topRight: 40 bottomRight: 0 bottomLeft: 40.

"polygon and star"
B5RegularPolygon sides: 5 radius: 60.
B5Star points: 7 outerRadius: 80 innerRadius: 35.

"bezier, bezierPoint, bezierTangent"
bezier := B5Bezier anchor1: 50 @ 300 control1: 100 @ 50 control2: 300 @ 50 anchor2: 350 @ 300.
bezier pointAt: 0.5.
bezier tangentAt: 0.5.
(B5CubicBezier a: 0 b: 10 c: 20 d: 30) pointAt: 0.5.   "15, the scalar bezierPoint"

"spline and curveDetail"
(B5Spline points: { 50 @ 300. 150 @ 100. 250 @ 300 }) curveDetail: 30.

"caps and factory"
B5Line new strokeCap: B5StrokeCap round.
B5ShapeFactory named: #star.
B5ShapeFactory kinds.
```

## Tests
`B5ClosedShapesTests` (rounded rect, polygon, star, factory), `B5CurvesTests` (cubic Bezier, `B5Bezier`, `B5Spline`), and `B5StrokeCapTests` rewritten for the cap objects. The whole `Bloc5` package ran green in Pharo 14 through the MCP server: 95 tests (70 before the phase). The 6 examples of `B5CurvesExamples` ran without error.

## Known limits and deferred items
- **`extent` before layout**: Bloc answers `0@0` from `extent` until the element is laid out. The tests read the extent given through `constraints`.
- **`B5Spline` is a polyline** of `curveDetail` pieces per segment, not a true path, so a very low `curveDetail` shows corners. `B5Bezier` is exact.
- **`B5Spline` has no `curveTightness`**; it is plain Catmull-Rom.
- **`B5Bezier` is one cubic**. Several cubics joined in one shape are Phase 3 (`B5ShapeBuilder`).
- **Open shapes** (`B5Bezier`, `B5Spline`) have no `position:` through `mode:`: their points are in the coordinates you give, like `B5Curve`.
- **`B5Star`/`B5RegularPolygon`** take their position from the center of the shape in `#center` mode (the default).
- The default cap is still `B5SquareCap` (flat), not round as in p5.js. `B5Arc` is still `B5OpenShape` in the hierarchy but its fill modes are unchanged.

## Decisions
- **`B5CubicBezier` is separate from `B5Bezier`** so `bezierPoint(a, b, c, d, t)` on plain numbers and on points share one implementation, and the math is tested without Bloc. Alternative rejected: methods on `Number` and `Point`.
- **Stroke caps are objects** like the joins, so adding a cap needs no change in the trait. Alternative rejected: keep the symbol and the `caseOf:`.
- **`B5RoundedRect` subclasses `B5Rect`** instead of a `radii:` option on `B5Rect`, so a plain rect stays plain and a rounded one has its own radii state.
- **`B5RadialShape` as a Template Method** because polygon and star differ only in the radius of each vertex.
- **`B5ShapeFactory` discovers the shapes** from `B5Shape allSubclasses` and `kindName`, so a new shape needs nothing registered. Abstract classes answer `isAbstractShape` (compared to `self`, not inherited).
