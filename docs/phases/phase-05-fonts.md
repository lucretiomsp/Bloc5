# Phase 5 (addition): loadFont

p5.js `loadFont(path)` loads a font file and `textFont(font)` uses it. Bloc5 does the same: the file is read by FreeType, its faces are registered in Bloc's font manager and a `B5Font` of the family is answered.

## Usage
```smalltalk
| space font |
space := B5Space new.
font := space loadFont: '/Library/Fonts/OpenSans-Regular.ttf'.   "a B5Font, size 16"
space loadFont: '/Library/Fonts/OpenSans-Bold.ttf'.              "same family: its bold face"
space addChild: ((B5Text string: 'Hello' at: 40 @ 100)
	textFont: (font withSize: 48 ) ;
	yourself).
space show.
```
Also available: `B5Font loadFrom: path`, `B5FontLoader new loadAllIn: aDirectory` (one `B5Font` per family) and `space availableFonts` (the names `textFont:` accepts).

## p5.js mapping
| p5.js | Bloc5 |
|---|---|
| `loadFont(path)` | `B5Space>>loadFont:` / `B5Font class>>loadFrom:` (a path string or a `FileReference`) |
| `textFont(font)` | `textFont:` with the answered `B5Font`, or with the family name once loaded |
| `textStyle(BOLD)` | `font withEmphasis: #bold`: uses the bold face of the family if its file was loaded, else Bloc fakes it |
| fonts available | `availableFonts` |

Supported files: `.ttf`, `.otf`, `.ttc` (a collection can hold several families).

## Classes
- **`B5FontLoader`**: *Factory* of `B5Font` and *Facade* over `AeFontManager` and FreeType. It has no state: the registry is Bloc's, the one text elements already read by family name.
- **`B5FontLoadError`**: signalled for a missing file, a file that is not a font, or a file without a face.
- **`B5Font class>>loadFrom:`**, **`B5Space>>loadFont:`**, **`B5Space>>availableFonts`**: the p5.js-like entry points that delegate to the loader.

## Behaviour to know
- The registration lasts as long as the image (the manager is Bloc's global one). Loading a file twice is harmless: the first registered face of a family/weight/slant is kept.
- `loadAllIn:` skips the files that fail to load (directories of fonts contain strange files) and ignores subdirectories.
- A `B5Font` is still an immutable value: `loadFont:` answers size 16, use `withSize:`.

## Tests
`B5FontLoaderTests` (8 tests, 259 in the package). The font file is written from the font Bloc embeds (`AeSourceCodePro_Italic`), so no test depends on the fonts of the machine.

## Playground
`docs/phases/phase-05-fonts-playground.st`: list families, load a file, regular/bold/italic of a family, a specimen of a whole directory, width comparison, a font written to a temporary file, and the error case. Change the paths to fonts you have.

## Decisions
- **No `B5FontCache`/global registry of our own.** Bloc already has one; a second would be global state and would drift from it.
- **`load:` answers a font, not a name**, as `loadFont` answers a `p5.Font`, so the result goes straight into `textFont:`.
- **Rejected:** loading by URL (p5.js allows it); only local files for now.

## Still deferred
Text outline, `textToPoints`, `fontBounds`, `loadPixels`, `blend`.
