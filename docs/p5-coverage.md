# p5.js coverage

Status: done, partial, planned, won't do. Updated at the end of each phase (last: Phase 4).

| p5 | Status | Bloc5 equivalent |
|---|---|---|
| `circle`, `ellipse`, `rect`, `square`, `triangle`, `quad`, `arc`, `line`, `point` | done | `B5Circle`, `B5Ellipse`, `B5Rect`, `B5Square`, `B5Triangle`, `B5Quad`, `B5Arc`, `B5Line`, `B5Point` |
| `curve` | done | `B5Curve` (Catmull-Rom, four points) |
| `bezier`, `bezierPoint`, `bezierTangent` | done | `B5Bezier`, `B5CubicBezier>>pointAt:`, `tangentAt:` |
| `spline`, `curveDetail` | done | `B5Spline`, `curveDetail:` |
| `rect` with corner radii | done | `B5RoundedRect` |
| polygon, star (p5 examples) | done | `B5RegularPolygon`, `B5Star` |
| `beginShape`, `endShape`, `vertex` | done | `B5ShapeBuilder>>beginShape`, `beginShape:`, `vertex:`, `endShape`, `endShape:` (answers a `B5CustomShape`) |
| `beginShape(kind)`: `POINTS`, `LINES`, `TRIANGLES`, `TRIANGLE_FAN`, `TRIANGLE_STRIP`, `QUADS`, `QUAD_STRIP` | done | `B5ShapeKind` (`#points #lines #triangles #triangleFan #triangleStrip #quads #quadStrip`) |
| `endShape(CLOSE)` | done | `endShape: #close` (`B5ShapeEnding`) |
| `bezierVertex`, `splineVertex` | done | `B5ShapeBuilder>>bezierVertex:control2:anchor:`, `splineVertex:` |
| `beginContour`, `endContour` | done | `B5ShapeBuilder>>beginContour`, `endContour` (holes) |
| `quadraticVertex`, `arcVertex` | planned | not done |
| `curveTightness` | planned | not done |
| `text` | partial | `B5Text` |
| `image` | partial | `B5Image` |
| `fill`, `noFill`, `stroke`, `noStroke`, `strokeWeight`, `strokeCap` | done | `fill:`, `noFill`, `stroke:`, `noStroke`, `strokeWeight:`, `strokeCap:` (`B5StrokeCap` objects: `B5RoundCap`, `B5SquareCap`, `B5ProjectCap`) |
| `strokeJoin` | done | `strokeJoin:` with `B5StrokeJoin` (miter, round, bevel) |
| `colorMode`, `color` | done | `B5ColorMode` (`B5RGBMode`, `B5HSBMode`, `B5HSLMode`), `B5Color`, `B5Space>>colorMode:` |
| `red`, `green`, `blue`, `alpha`, `hue`, `saturation`, `brightness`, `lightness` | done | `B5Color` readers |
| `lerpColor` | done | `B5Color>>lerp:amount:` |
| `background`, `clear` | done | `B5Space>>background:`, `clear` |
| `blendMode`, `erase`, `noErase`, `smooth`, `noSmooth` | planned | needs a renderer hook, Phase 8 (`B5Renderer`) |
| `rectMode`, `ellipseMode` | done | `B5Mode` subclasses (center, corner, radius, corners), `at:size:` |
| `translate`, `rotate`, `scale`, `shearX`, `shearY`, `applyMatrix`, `resetMatrix` | done | `B5Transformable` trait, `B5Transformation` commands in a `B5TransformStack` |
| `angleMode` | done | `B5AngleMode` (degrees default) |
| `push`, `pop` | won't do | `B5Group` (Composite), by design |
| `frameRate` | done | `B5Space>>frameRate:` |
| `mouseX`, `mouseY` | partial | `B5EventHandler` |
| `map`, `norm` | done | `Number` extensions |
| `random`, `randomSeed` | done | `B5UniformRandom` (`next`, `nextBelow:`, `nextFrom:to:`, `choose:`), `seed:`, `B5Space>>randomSource`, `randomSeed:` |
| `randomGaussian` | done | `B5GaussianRandom` |
| `noise`, `noiseSeed`, `noiseDetail` | done | `B5NoiseSource`, `B5PerlinNoise`, `B5Space>>noiseSeed:`, `noiseDetail:falloff:` |
| `constrain`, `lerp`, `mag`, `smoothstep` | done | `Number>>constrainFrom:to:`, `lerpTo:amount:`, `magnitudeWith:`, `smoothstepFrom:to:` |
| `dist` | done | `B5Vector>>dist:`, `Point>>dist:` |
| `degrees`, `radians` | done | Pharo `radiansToDegrees`, `degreesToRadians` |
| `createVector`, `p5.Vector` | done | `B5Vector` (immutable, see phase-04-math.md), `B5Space>>createVectorX:y:z:` |
| everything else | planned | see ROADMAP.md |
