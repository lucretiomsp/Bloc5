# p5.js coverage

Status: done, partial, planned, won't do. Updated at the end of each phase (last: Phase 1).

| p5 | Status | Bloc5 equivalent |
|---|---|---|
| `circle`, `ellipse`, `rect`, `square`, `triangle`, `quad`, `arc`, `line`, `point` | done | `B5Circle`, `B5Ellipse`, `B5Rect`, `B5Square`, `B5Triangle`, `B5Quad`, `B5Arc`, `B5Line`, `B5Point` |
| `curve` | partial | `B5Curve` (Catmull-Rom); `curveDetail` planned |
| `text` | partial | `B5Text` |
| `image` | partial | `B5Image` |
| `fill`, `noFill`, `stroke`, `noStroke`, `strokeWeight`, `strokeCap` | done | `fill:`, `noFill`, `stroke:`, `noStroke`, `strokeWeight:`, `strokeCap:` (`B5Style`) |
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
| rounded rect, polygon, star, bezier, spline | planned | Phase 3 |
| everything else | planned | see ROADMAP.md |
