# Phase 5 — Text and image

## Goal
Make `B5Text` and `B5Image` as complete as the shapes: typography with alignment, leading and wrapping, and images with modes, tint, filters, pixel access, copy, mask and save. Both are now `B5Shape`s, so they have a `B5Style`, transformations, events and the positioning modes, like every other shape. Nothing here needs a sketch.

`B5Text` did not work at the start of the phase: `initialize` sent `string:`, which Bloc no longer has, so `B5Text new` failed, and it had no tests. It was rebuilt, and its old selectors (`text:`, `fontSize:`, `fontName:`, `fill:`, `string:at:`) still work.

## p5.js functions covered

### Text
| p5 | Bloc5 |
|---|---|
| `text(str, x, y)` | `B5Text string:at:`, or `text:` and `position:` |
| `text(str, x, y, w, h)` | `at:size:` (or `maxWidth:` and `maxHeight:`) |
| `textFont(name)`, `textFont(font)` | `textFont:` with a family name (keeps the size) or a `B5Font`. `fontName:` is the same |
| `textSize(n)` | `textSize:` (also sets the leading, as p5.js does). `fontSize:` is the same |
| `textStyle(s)` | `textStyle:` with `#normal #italic #bold #boldItalic`. The getter is `fontEmphasis` |
| `textAlign(h, v)` | `textAlign:` and `textAlign:vertical:` (`#left #center #right`, `#top #center #bottom #baseline`) |
| `textLeading(n)` | `textLeading:`, `textLeading` |
| `textWrap(WORD / CHAR)` | `textWrap:` with `#word` or `#char` |
| `textWidth(str)` | `textWidth:` (and `textWidth`, the width of the block) |
| `textAscent()`, `textDescent()` | `textAscent`, `textDescent` |
| `textBounds()` | `textBounds`, a `Rectangle` in the coordinates of the parent |
| `fill(c)`, `noFill()` | `fill:`, `noFill`: they color the glyphs |

### Image
| p5 | Bloc5 |
|---|---|
| `loadImage(path)` | `B5Image fromFilePath:` |
| `createImage(w, h)` | `B5Image width:height:` (transparent) |
| `image(img, x, y, w, h)` | `at:size:` (or `position:` and `extent:`) |
| `imageMode(m)` | `mode:` with `#corner` (default), `#center`, `#corners` |
| `image(img, dx, dy, dw, dh, sx, sy, sw, sh)` | `at:size:` and `sourceRect:` |
| `tint(c)`, `noTint()` | `tint:`, `noTint`, `tint` |
| `filter(GRAY / INVERT / OPAQUE)` | `filter: #gray`, `#invert`, `#opaque` |
| `filter(THRESHOLD / POSTERIZE / BLUR, n)` | `filter:with:` (`#threshold` 0 to 1, `#posterize` levels, `#blur` radius) |
| `filter(ERODE / DILATE)` | `filter: #erode`, `#dilate` |
| `get(x, y)`, `set(x, y, c)` | `colorAt:`, `colorAt:put:` |
| `get(x, y, w, h)` | `copyFrom:` (a new image) |
| `copy(src, sx, sy, sw, sh, dx, dy, dw, dh)` | `copy:of:to:` |
| `mask(img)` | `mask:` |
| `resize(w, h)` | `resize:` |
| `save(name)` | `saveTo:` (PNG) |

## Classes added or changed

### Text
| Class | Pattern | Why |
|---|---|---|
| `B5Text` (rebuilt, now a `B5Shape`) | Composite + Strategy | One Bloc text element per line as children, because a Bloc text element draws one line. `refreshText` is the single place that rebuilds them. `position:` is the anchor, which the alignment moves |
| `B5Font` | Value object | Family, size, emphasis. Immutable (`withSize:`…), measures `widthOf:`, `ascent`, `descent` through Bloc and remembers the widths |
| `B5FontEmphasis` and `B5NormalEmphasis`, `B5ItalicEmphasis`, `B5BoldEmphasis`, `B5BoldItalicEmphasis` | Strategy, Factory Method | `textStyle()`: each emphasis configures the Bloc text itself |
| `B5TextAlign`, `B5HorizontalAlign` (`B5LeftAlign`, `B5CenterAlign`, `B5RightAlign`), `B5VerticalAlign` (`B5TopAlign`, `B5MiddleAlign`, `B5BottomAlign`, `B5BaselineAlign`) | Strategy, Template Method | `textAlign()` has two axes, so two abstract classes. Both answer `anchorOffsetIn:` a layout. The horizontal ones also place each line |
| `B5TextWrap`, `B5WordWrap`, `B5CharWrap` | Strategy, Template Method | `linesOf:font:maxWidth:` is the one algorithm, only `tokensOf:` changes |
| `B5TextStyle` | Value object / Composite of attributes | The typographic state: font, alignments, leading, wrap. `B5Style>>textStyle` owns one, so every shape and the space have one |
| `B5TextLayout`, `B5TextLine` | Value object, Facade over the strategies | The result of laying a string out: the lines, where they start, the block size, the anchor offset. Computed once, never changed |
| `B5Style` | — | New `textStyle` and `tint` |

### Image
| Class | Pattern | Why |
|---|---|---|
| `B5Image` (rebuilt, now a `B5Shape`) | Template (single `refreshImage`) | `imageMode` is the `mode:` of the shapes. Source, sub rectangle, tint and extent become the background in one place |
| `B5ImageFilter` | Decorator / Chain of Responsibility, Factory Method | A filter turns a Form into a new Form. `,` joins filters |
| `B5FilterChain` | Composite | A chain is a filter, so chains nest |
| `B5NoFilter` | Null Object | An image with no tint asks a filter anyway |
| `B5PixelFilter` and `B5GrayFilter`, `B5InvertFilter`, `B5OpaqueFilter`, `B5ThresholdFilter`, `B5PosterizeFilter`, `B5TintFilter` | Template Method | One hook, `colorFor:` |
| `B5NeighbourhoodFilter` and `B5BlurFilter`, `B5ErodeFilter`, `B5DilateFilter` | Template Method | One hook, `colorAmong:` the neighbours |
| `B5MaskFilter` | Decorator | The one filter built with another image |

Extensions: `Symbol>>asB5FontEmphasis`, `asB5HorizontalAlign`, `asB5VerticalAlign`, `asB5TextWrap`, `asB5ImageFilter` and `String>>asB5Font`, `asB5FontIn:` (double dispatch, so `textStyle: #bold` and `textStyle: B5FontEmphasis bold` both work without type tests).

## Class diagram
```mermaid
classDiagram
    B5Shape <|-- B5Text
    B5Shape <|-- B5Image
    B5Style o-- B5TextStyle
    B5Text ..> B5TextLayout : refreshText
    B5TextLayout ..> B5TextWrap : lines
    B5TextLayout ..> B5TextAlign : offsets
    B5TextLayout o-- "*" B5TextLine
    B5TextStyle o-- B5Font
    B5TextStyle o-- B5HorizontalAlign
    B5TextStyle o-- B5VerticalAlign
    B5TextStyle o-- B5TextWrap
    B5Font o-- B5FontEmphasis
    B5TextAlign <|-- B5HorizontalAlign
    B5TextAlign <|-- B5VerticalAlign
    B5HorizontalAlign <|-- B5LeftAlign
    B5HorizontalAlign <|-- B5CenterAlign
    B5HorizontalAlign <|-- B5RightAlign
    B5VerticalAlign <|-- B5TopAlign
    B5VerticalAlign <|-- B5MiddleAlign
    B5VerticalAlign <|-- B5BottomAlign
    B5VerticalAlign <|-- B5BaselineAlign
    B5TextWrap <|-- B5WordWrap
    B5TextWrap <|-- B5CharWrap
    B5FontEmphasis <|-- B5NormalEmphasis
    B5FontEmphasis <|-- B5ItalicEmphasis
    B5FontEmphasis <|-- B5BoldEmphasis
    B5FontEmphasis <|-- B5BoldItalicEmphasis
    B5Image o-- B5ImageFilter : tint
    B5ImageFilter <|-- B5NoFilter
    B5ImageFilter <|-- B5FilterChain
    B5ImageFilter <|-- B5PixelFilter
    B5ImageFilter <|-- B5NeighbourhoodFilter
    B5ImageFilter <|-- B5MaskFilter
    B5FilterChain o-- "*" B5ImageFilter
    B5PixelFilter <|-- B5GrayFilter
    B5PixelFilter <|-- B5InvertFilter
    B5PixelFilter <|-- B5OpaqueFilter
    B5PixelFilter <|-- B5ThresholdFilter
    B5PixelFilter <|-- B5PosterizeFilter
    B5PixelFilter <|-- B5TintFilter
    B5NeighbourhoodFilter <|-- B5BlurFilter
    B5NeighbourhoodFilter <|-- B5ErodeFilter
    B5NeighbourhoodFilter <|-- B5DilateFilter
```

## Usage examples
All of them are in `B5TextExamples` and `B5ImageExamples` (`<script:>`). For a walk through every feature, paste the blocks of [phase-05-playground.st](phase-05-playground.st) in a Playground one at a time: each says what you should see.

```smalltalk
"text: a wrapping box, centered on its anchor"
| space title box |
space := B5Space new.
title := B5Text string: 'Hello' at: 300 @ 60.
title textSize: 48; textStyle: #bold; textAlign: #center vertical: #center; fill: Color red.
box := B5Text new text: 'The quick brown fox jumps over the lazy dog'; at: 20 @ 150 size: 200 @ 300; yourself.
space addChild: title; addChild: box.
title textWidth: 'Hello'.      "how wide a string is in this font"
title textBounds.              "the rectangle the text covers"
space show.

"image: mode, tint and a chain of filters"
| img |
img := B5Image fromFilePath: 'cat.png'.
img mode: #center; at: 300 @ 300 size: 200 @ 150.
img tint: (Color red alpha: 0.5).
img filter: (B5ImageFilter gray , (B5ImageFilter blur: 2)).
img colorAt: 10 @ 10.
img saveTo: 'out.png'.
```

## Known limits and deferred items
- **`loadFont`:** done, see [phase-05-fonts.md](phase-05-fonts.md).
- **Outline of the glyphs:** `stroke:` on a text is kept in its style but not drawn. A Bloc border would be a box around the whole text.
- **Default vertical alignment** is `#top` (the corner is the position, as `B5Text` always had), not the baseline of p5.js. `textAlign: #left vertical: #baseline` gives the p5.js behaviour. The default size is 16 (p5.js: 12).
- **`maxHeight`** cuts the lines that do not fit (at least one is kept). The vertical alignments use the height of the lines, not of the box.
- **`blend`** needs `blendMode`, which moved to Phase 8. `saveCanvas` and `saveGif` belong to Phase 7 (`B5Saver`), and `saveTo:` is a first step. `loadPixels`/`pixels[]`/`updatePixels` are not done: use `colorAt:` and `colorAt:put:`. Shaders for `filter()` are planned.
- **Speed:** filters visit every pixel through `Form>>colorAt:`, which is fine for the sizes of a sketch and slow for a large photograph. The blur is a box blur.
- **Sharing a Form:** `B5Image` copies the Form it is given, so changing the original later changes nothing.

## Decisions
- **`B5Text` is a `B5Shape` with one child per line.** Rejected: keeping `BlTextElement` as the superclass. It draws a single line (a line break shows as a glyph) and has no wrap, no alignment, no style and no transformations from the shapes.
- **Alignment as two Strategy hierarchies, one per axis.** Rejected: one `B5TextAlign` with nine combinations (the axes are independent in p5.js) and a symbol with `ifTrue:` chains.
- **Leading follows the size** (1.25 times, as p5.js) and is stored as a number, not as "automatic" with a nil test.
- **No `B5FontCache` singleton.** The roadmap named a Flyweight. A shared global cache is the class-side state the principles forbid, and Bloc already caches fonts. `B5Font` is an immutable value that remembers its own measured widths, and a `B5TextStyle` shares it between copies.
- **`imageMode` is the existing `mode:`.** Rejected: a new `B5ImageMode` hierarchy, because `#corner #center #corners` are exactly the `B5Mode` strategies and `at:size:` already places them.
- **`tint` does not change the source.** It is a `B5TintFilter` applied when the image is shown, so `noTint` brings the colors back. `filter:` does change the source, as p5.js does.
- **Filters are objects that answer a new Form** and never change theirs, so they chain, can be tested on a one pixel Form and can be reused. Rejected: a method per filter on `B5Image` with a symbol switch.
- **Reload note (tooling):** the first `repository_reload` after `B5Text` changed its superclass (`BlTextElement` to `B5Shape`) dropped the class from the image, and later reloads did not always pick up edits. The files on disk are the truth: if a class is missing or stale after a reload, load its Tonel file again.
