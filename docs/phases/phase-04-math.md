# Phase 4 — Math and random

## Goal
The numeric toolkit of p5.js: random numbers, seedable noise, vectors and the small math helpers. Everything is a plain collaborator, so it works with no sketch: create the object and pass it, or use the ones a `B5Space` owns.

## p5.js functions covered

| p5 | Bloc5 |
|---|---|
| `random()` | `B5UniformRandom>>next` |
| `random(max)`, `random(min, max)` | `nextBelow:`, `nextFrom:to:` |
| `random(array)` | `choose:` |
| `randomSeed(n)` | `B5RandomSource>>seed:` and `B5Space>>randomSeed:` |
| `randomGaussian(mean, sd)` | `B5RandomSource gaussianMean:deviation:` then `next` |
| `noise(x, y, z)` | `B5NoiseSource>>valueAt:`, `valueAtX:y:`, `valueAtX:y:z:` |
| `noiseSeed(n)` | `B5NoiseSource>>seed:` and `B5Space>>noiseSeed:` |
| `noiseDetail(lod, falloff)` | `B5PerlinNoise>>octaves:falloff:` and `B5Space>>noiseDetail:falloff:` |
| `constrain(n, low, high)` | `Number>>constrainFrom:to:` |
| `lerp(start, stop, amt)` | `Number>>lerpTo:amount:` |
| `mag(x, y)` | `Number>>magnitudeWith:` |
| `dist(...)` | `B5Vector>>dist:` (and Pharo's `Point>>dist:`) |
| `smoothstep` | `Number>>smoothstepFrom:to:` |
| `degrees`, `radians` | already in Pharo: `radiansToDegrees`, `degreesToRadians` |
| `createVector(x, y, z)` | `B5Vector x:y:z:`, `B5Space>>createVectorX:y:z:`, `Point>>asB5Vector` |
| `map`, `norm` | done before this phase (`Number` extensions) |

`p5.Vector` (the 31 operations): `set`/`copy`, `add`, `sub`, `mult`, `div`, `rem`, `mag`, `magSq`, `dot`, `cross`, `dist`, `normalize`, `limit`, `setMag`, `heading`, `setHeading`, `rotate`, `angleBetween`, `lerp`, `slerp`, `reflect`, `array`, `equals`, `toString`, `clampToZero`, `fromAngle`, `fromAngles`, `random2D`, `random3D`. Each is in the class comment of `B5Vector` with its Pharo selector.

## Classes added or changed

| Class | Pattern | Why |
|---|---|---|
| `B5RandomSource` | Strategy | Abstract: `next` and `seed:`. Class side builds the strategies (`uniform`, `uniformSeed:`, `gaussian`, `gaussianMean:deviation:`) |
| `B5UniformRandom` | Strategy | `random()`: owns a Pharo `Random`, ranges and `choose:` |
| `B5GaussianRandom` | Strategy | `randomGaussian()`: Box-Muller over a `B5UniformRandom` it owns (or is given), so seeding it makes it repeat |
| `B5NoiseSource` | Strategy, Template Method | Abstract: `valueAt:`, `valueAtX:y:` and `valueAtX:y:z:` all end in `valueAtX:y:z:` |
| `B5PerlinNoise` | Strategy | The p5.js algorithm: a table of 4096 values, cosine interpolation, octaves with a falloff |
| `B5Vector` | Value object | Immutable `x y z`. Every operation answers a new vector |
| `B5Space` | — | Owns `randomSource` and `noiseSource` (replaceable), `randomSeed:`, `noiseSeed:`, `noiseDetail:falloff:`, `createVectorX:y:` |
| `Number` and `Point` extensions | — | `constrainFrom:to:`, `lerpTo:amount:`, `magnitudeWith:`, `smoothstepFrom:to:`, `Point>>asB5Vector` |

## Class diagram
```mermaid
classDiagram
    B5RandomSource <|-- B5UniformRandom
    B5RandomSource <|-- B5GaussianRandom
    B5GaussianRandom o-- B5UniformRandom : draws from
    B5NoiseSource <|-- B5PerlinNoise
    B5Space o-- B5RandomSource
    B5Space o-- B5NoiseSource
    B5Space ..> B5Vector : creates
    B5Vector ..> B5UniformRandom : random2D, random3D
    B5Vector ..> B5AngleMode : headingIn:, rotate:in:
```

## Usage examples
All of them are in `B5MathExamples` (`<script:>`). For a walk through every feature, paste the blocks of [phase-04-playground.st](phase-04-playground.st) in a Playground one at a time: each says what you should see.

```smalltalk
"random with a seed: the same numbers every time"
| random |
random := B5RandomSource uniformSeed: 42.
random nextFrom: 10 to: 20.
random choose: #(red green blue).

"a bell curve"
(B5RandomSource gaussianMean: 100 deviation: 15) next.

"noise, from the space"
space := B5Space new.
space noiseSeed: 7.
space noiseDetail: 3 falloff: 0.4.
space noiseSource valueAt: 0.5.

"vectors are values"
v := B5Vector x: 3 y: 4.
v mag.                          "5.0"
(v add: (B5Vector x: 1 y: 1)) array.
v setMag: 10.

"helpers"
15 constrainFrom: 0 to: 10.    "10"
10 lerpTo: 20 amount: 0.5.      "15"
```

## Tests
`B5VectorTests` (16) and `B5MathTests` (12): arithmetic, cross/dot, signed angles, heading and rotation (radians and `B5AngleMode`), `lerp`, `slerp`, `reflect`, `limit`/`setMag`, seeds that repeat, ranges, the mean and deviation of the gaussian source, noise that is seeded, in [0, 1] and smooth, the sources of `B5Space`. The whole `Bloc5` package ran green in Pharo 14 through the MCP server: 151 tests (123 before the phase).

## Known limits and deferred items
- **Vectors are immutable.** p5.Vector `add()`, `mult()`... change the receiver; here they answer a new vector. Use the answer.
- **Radians.** `heading`, `rotate:`, `angleBetween:` and `fromAngle:` use radians, as p5.Vector does by default. `headingIn:` and `rotate:in:` take a `B5AngleMode`. They do not read the angle mode of a space (a vector knows nothing about a space).
- **Noise values differ from p5.js** for a given seed: the table is filled by a Pharo `Random`, not by the p5.js linear congruential generator. The shape of the noise and the `noiseDetail` meaning are the same.
- **No global random.** There is no `random` message on `B5Space`; ask `space randomSource`. Replace it with `randomSource:` to change the distribution for the whole space.
- p5.js 2.0 `noise` is not different from 1.x here. `p5.Vector` methods that take arrays or several argument shapes (`add(x, y, z)`) are not copied; use `B5Vector x:y:z:`.

## Decisions
- **Strategy, not flags.** A distribution is an object; there is no `isGaussian` anywhere. A later distribution is one more subclass.
- **`choose:`, `nextBelow:` and `nextFrom:to:` are only on `B5UniformRandom`**, because they make no sense for a bell curve (a gaussian can leave the range).
- **Value object for vectors**, so they can be shared, used as keys and compared with `=` without surprises.
- **No Singleton.** The space owns its sources; tests and a later `B5Sketch` can own their own.
