# Phase 0 — Stabilize

## Goal
Clean base before building p5.js parity: fix known bugs, make tests portable, align the README with the code.

## p5.js functions covered
No new p5 functions. Behaviour fixed for existing ones:

| p5 | Bloc5 | Fix |
|---|---|---|
| `line()` | `B5Line>>endPoint:` | No longer shows `Object inform:` on each call |
| `curve()` | `B5Curve>>refreshGeometry` | No longer overwrites stroke (blue) / weight (3); defaults moved to `initialize`; honours `stroke:`, `strokeWeight:`, `strokeCap:` through `buildOpenPathBorder` |
| `text()` / `textSize()` | `B5Text>>fontSize:` | Keeps the current `textColor` instead of forcing orange |
| `point()` | `B5Point` | Removed the `position` instance variable that shadowed `BlElement>>position` |
| hit test | `Point>>isHitAt:` | Now returns its result |

## Classes added or changed
- `B5Line`, `B5Curve`, `B5Text`, `B5Point`, `Point` (extension): bug fixes above. No new class, so no new pattern. `B5Curve` now reuses the `B5OpenPathStroke` trait like the other `B5OpenShape` subclasses (removes duplicated cap code, which also used an inconsistent `#butt` symbol).
- Tests: `B5ImageTests>>testFromFile` writes a temporary PNG instead of a hard-coded path; `B5ShapesTests>>testB5RectCreation` compares a `B5Rect` geometry class with Bloc's rectangle geometry; `B5StrokeCapTests>>testDefaultCapIsSquare` is renamed to match its assertion (the default is `#square`, deliberate deviation from p5's ROUND); `B5ImageTests>>testFromFile` asserts the loaded form's extent (no layout runs headless).

## Class diagram
```mermaid
classDiagram
    BlElement <|-- B5Shape
    B5Shape <|-- B5OpenShape
    B5Shape <|-- B5Point
    B5OpenShape <|-- B5Line
    B5OpenShape <|-- B5Curve
    B5OpenShape ..> B5OpenPathStroke : uses trait
    BlTextElement <|-- B5Text
```

## Usage examples
```smalltalk
B5Curve p1: 20@200 p2: 80@120 p3: 160@220 p4: 220@140.
(B5Curve p1: 20@200 p2: 80@120 p3: 160@220 p4: 220@140) stroke: Color red; strokeWeight: 8.
```

## Known limits and deferred items
- `B5OpenPathStroke>>capStyle` calls itself; masked because `B5OpenShape` overrides it. Remove in Phase 2.
- `blCapSelector` still uses `caseOf:`; to be replaced by Strategy objects in Phase 2.
- `B5Text` has several redundant instance variables; reworked in Phase 6.
- Tests were edited as files and not run in this session. Load the package and run the `Bloc5` tests in Pharo.

## Decisions
- Curve defaults live in `initialize` (alternative: keep resetting in `refreshGeometry`, rejected as it destroys user state).
- README lists only implemented shapes (alternative: implement the missing ones now, rejected, they belong to Phase 3).
