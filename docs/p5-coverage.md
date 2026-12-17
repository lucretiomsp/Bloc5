# p5.js coverage

Status: done, partial, planned, won't do. Updated at the end of each phase (last: Phase 7).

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
| `text` | done | `B5Text` (a `B5Shape`: one child per line), `B5Text class>>string:at:`, `at:size:` for the box |
| `textFont`, `textSize`, `textStyle` | done | `textFont:`, `textSize:`, `textStyle:` (`B5Font`, `B5FontEmphasis`); `fontName:` and `fontSize:` still work |
| `textAlign` | done | `textAlign:`, `textAlign:vertical:` (`B5HorizontalAlign`, `B5VerticalAlign`). Default vertical is `#top`, not baseline |
| `textLeading`, `textWrap` | done | `textLeading:`, `textWrap:` (`B5TextWrap`: `B5WordWrap`, `B5CharWrap`) |
| `textWidth`, `textAscent`, `textDescent`, `textBounds` | done | `textWidth:`, `textAscent`, `textDescent`, `textBounds` (`B5Font>>widthOf:`) |
| `loadFont`, `textFont(font)` from a file | done | `B5Space>>loadFont:`, `B5FontLoader`; see phases/phase-05-fonts.md |
| `textToPoints`, `fontBounds` | planned | not done |
| `fill` and `stroke` on text | partial | `fill:` colors the glyphs. The outline from `stroke` is kept in the style but not drawn |
| `image`, `loadImage`, `createImage` | done | `B5Image` (a `B5Shape`): `fromFilePath:`, `fromForm:`, `width:height:`, `at:size:`, `sourceRect:` |
| `imageMode` | done | `mode:` (`#corner`, `#center`, `#corners`), as `rectMode` |
| `tint`, `noTint` | done | `tint:`, `noTint` (`B5TintFilter`, `B5Style>>tint`) |
| `filter` | done | `filter:`, `filter:with:` (`B5ImageFilter`: gray, invert, opaque, threshold, posterize, blur, erode, dilate). Shaders are planned |
| `get`, `set` | done | `colorAt:`, `colorAt:put:`, `copyFrom:` |
| `copy`, `mask`, `resize`, `save` | done | `copy:of:to:`, `mask:` (`B5MaskFilter`), `resize:`, `saveTo:` (PNG) |
| `loadPixels`, `pixels`, `updatePixels` | planned | use `colorAt:` and `colorAt:put:` |
| `blend`, `saveCanvas`, `saveGif` | planned | `blend` needs `blendMode` (Phase 8); `save*` are Phase 7 (`B5Saver`) |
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
| `createButton`, `createCheckbox`, `createSlider`, `createInput` | done | `B5Space>>controls` (`B5ControlFactory`): `createButton:`, `createCheckbox:checked:`, `createSlider:max:value:step:`, `createInput:`. Controls are `B5Control` elements, see phase-07-data-dom.md |
| `value`, `checked`, `input(fn)`, `changed(fn)` on controls | done | `value`, `value:`, `checked`, `checked:`, `onChange:` / `B5ControlChanged` |
| `createP` | done | `B5Text` |
| `createSelect`, `createRadio`, `createColorPicker`, `createFileInput`, `createImg`, `createDiv` | planned | new `B5Control` subclasses, not started |
| event handlers (`mousePressed`, `keyPressed`, `windowResized`, touch…) | won't do | Bloc5 stays with the Bloc event API (`BlMouseDownEvent`, `addEventHandlerOn:do:`, the `B5EventHandler` shortcuts). Phase 6 was skipped on purpose |
| `loadJSON`, `loadStrings`, `loadTable`, `loadXML`, `save*`, `storeItem`/`getItem`, `day`/`hour`/…, `nf*`, `print` | planned | deferred from Phase 7, not started |
| everything else | planned | see ROADMAP.md |
