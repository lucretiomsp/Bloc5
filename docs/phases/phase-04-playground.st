"Phase 4 playground (math and random). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-04-math.md and says what you should see.
 Load the Bloc5 package first. Close the window before running the next block.
 Blocks that only print say so: open the Transcript (World > Tools > Transcript) to read them."


"=== 1. randomSeed: the same numbers every time ===
Expected: two rows of 20 dots with the SAME heights (same seed 42), and a third row that is
different (seed 43). The Transcript prints the first numbers of each source."
| space |
space := B5Space new.
{ 42. 42. 43 } withIndexDo: [ :seed :row |
	| random |
	random := B5RandomSource uniformSeed: seed.
	Transcript show: 'seed ', seed printString, ': '.
	1 to: 20 do: [ :i | | height |
		height := random nextFrom: 0 to: 80.
		i <= 4 ifTrue: [ Transcript show: height printString; show: ' ' ].
		space addChild: (B5Circle new
				 diameter: 12;
				 fill: ({ Color blue. Color blue. Color red } at: row);
				 position: (40 + (i * 25)) @ (row * 150 + 100 - height);
				 yourself) ].
	Transcript cr ].
space show.


"=== 2. random(): ranges, choose and random colors ===
Expected: 60 circles at random places and sizes, each in one of four colors picked with choose:."
| space random colors |
space := B5Space new.
random := B5RandomSource uniform.
colors := { Color red. Color orange. Color blue. Color green }.
60 timesRepeat: [
	space addChild: (B5Circle new
			 diameter: (random nextFrom: 10 to: 50);
			 noStroke;
			 fill: ((random choose: colors) alpha: 0.7);
			 position: (random nextBelow: 600) @ (random nextBelow: 600);
			 yourself) ].
space show.


"=== 3. randomGaussian: a bell curve ===
Expected: a cloud of 500 blue dots, dense in the middle (300, 300) and thin at the edges.
Compare with block 2, where the dots are spread evenly."
| space xSource ySource |
space := B5Space new.
xSource := B5RandomSource gaussianMean: 300 deviation: 60.
ySource := B5RandomSource gaussianMean: 300 deviation: 60.
500 timesRepeat: [
	space addChild: (B5Circle new
			 diameter: 6;
			 noStroke;
			 fill: (Color blue alpha: 0.4);
			 position: xSource next @ ySource next;
			 yourself) ].
space show.


"=== 4. noise vs random: smooth against jagged ===
Expected: two lines made of the same number of points. The blue one (noise) is a smooth hill and valley line.
The red one below (random) is jagged."
| space noise random smooth jagged |
space := B5Space new.
noise := B5NoiseSource perlin seed: 7; yourself.
random := B5RandomSource uniformSeed: 7.
smooth := B5ShapeBuilder new.
jagged := B5ShapeBuilder new.
smooth beginShape.
jagged beginShape.
0 to: 100 do: [ :i |
	smooth vertex: (i * 6) @ (50 + ((noise valueAt: i / 20.0) * 200)).
	jagged vertex: (i * 6) @ (350 + (random next * 200)) ].
space addChild: (smooth endShape stroke: Color blue; strokeWeight: 2; yourself).
space addChild: (jagged endShape stroke: Color red; strokeWeight: 2; yourself).
space show.


"=== 5. noiseDetail: octaves and falloff ===
Expected: three lines of the same noise (same seed). Top, 1 octave: very smooth and round.
Middle, 4 octaves: the same shape with some small wiggles. Bottom, 8 octaves with a high falloff: rough."
| space |
space := B5Space new.
{ 1 -> 0.5. 4 -> 0.5. 8 -> 0.7 } withIndexDo: [ :setting :row |
	| noise builder |
	noise := B5NoiseSource perlin seed: 11; yourself.
	noise octaves: setting key falloff: setting value.
	builder := B5ShapeBuilder new.
	builder beginShape.
	0 to: 120 do: [ :i |
		builder vertex: (i * 5) @ (row * 170 - 60 + ((noise valueAt: i / 25.0) * 120)) ].
	space addChild: (builder endShape stroke: Color black; strokeWeight: 2; yourself) ].
space show.


"=== 6. noiseSeed: the same seed gives the same line ===
Expected: three lines. The first two (blue and a thicker light blue under it) are identical, so you only see one
thick blue line. The red one has another seed, so it is different."
| space |
space := B5Space new.
{ 5 -> Color lightBlue. 5 -> Color blue. 6 -> Color red } withIndexDo: [ :each :index |
	| noise builder |
	noise := B5NoiseSource perlin seed: each key; yourself.
	builder := B5ShapeBuilder new.
	builder beginShape.
	0 to: 100 do: [ :i | builder vertex: (i * 6) @ (150 + ((noise valueAt: i / 20.0) * 300)) ].
	space addChild: (builder endShape stroke: each value; strokeWeight: (index = 1 ifTrue: [ 12 ] ifFalse: [ 3 ]); yourself) ].
space show.


"=== 7. noise in 2D: valueAtX:y: ===
Expected: a 40 by 40 grid of gray squares that make soft clouds (dark and light blotches),
not television static."
| space noise |
space := B5Space new.
noise := B5NoiseSource perlin seed: 3; yourself.
0 to: 39 do: [ :x |
	0 to: 39 do: [ :y |
		space addChild: (B5Square new
				 mode: #corner;
				 noStroke;
				 fill: (Color gray: (noise valueAtX: x / 8.0 y: y / 8.0));
				 at: (x * 15) @ (y * 15) size: 15;
				 yourself) ] ].
space show.


"=== 8. The space owns the sources: randomSeed:, noiseSeed:, noiseDetail:falloff: ===
Expected: two rows of 25 circles. The top row uses the random source of the space (seeded) for the
height, the bottom row uses its noise source for the height, so it is smooth. Run it twice:
it is the same picture each time. The Transcript prints a sample."
| space |
space := B5Space new.
space randomSeed: 99.
space noiseSeed: 99.
space noiseDetail: 3 falloff: 0.5.
1 to: 25 do: [ :i |
	space addChild: (B5Circle new
			 diameter: 14;
			 fill: Color red;
			 position: (i * 22) @ (100 + (space randomSource nextFrom: 0 to: 100));
			 yourself).
	space addChild: (B5Circle new
			 diameter: 14;
			 fill: Color blue;
			 position: (i * 22) @ (350 + ((space noiseSource valueAt: i / 6.0) * 150));
			 yourself) ].
Transcript show: 'first random number of the space: ', (space randomSource nextFrom: 0 to: 100) printString; cr.
space show.


"=== 9. B5Vector: operations (prints only) ===
Expected: nothing is drawn. Read the Transcript: vectors are values, every operation answers a new one."
| a b |
a := B5Vector x: 3 y: 4.
b := B5Vector x: 1 y: 0.
Transcript
	show: 'a ', a printString; cr;
	show: 'a mag ', a mag printString, '  magSq ', a magSq printString; cr;
	show: 'a add: b ', (a add: b) printString, '  (a is still ', a printString, ')'; cr;
	show: 'a sub: b ', (a sub: b) printString; cr;
	show: 'a mult: 2 ', (a mult: 2) printString; cr;
	show: 'a normalize ', a normalize printString; cr;
	show: 'a setMag: 10 ', (a setMag: 10) printString; cr;
	show: 'a limit: 2 ', (a limit: 2) printString; cr;
	show: 'a dot: b ', (a dot: b) printString; cr;
	show: 'a cross: b ', (a cross: b) printString; cr;
	show: 'a dist: b ', (a dist: b) printString; cr;
	show: 'a heading (radians) ', a heading printString; cr;
	show: 'angle between a and b ', (a angleBetween: b) printString; cr;
	show: 'a lerp: b amount: 0.5 ', (a lerp: b amount: 0.5) printString; cr;
	show: 'a reflect: (0,1) ', (a reflect: (B5Vector x: 0 y: 1)) printString; cr.


"=== 10. B5Vector: rotate and limit, a fan of arrows ===
Expected: 8 black lines from the center of the window, turned 45 degrees from each other, each one a bit longer
than the one before (the vector is rotated and limited to a growing length)."
| space center velocity |
space := B5Space new.
center := space createVectorX: 300 y: 300.
velocity := space createVectorX: 150 y: 0.
0 to: 7 do: [ :i |
	| arrow |
	arrow := (velocity rotate: i * Float pi / 4) limit: 100 + (i * 20).
	space addChild: ((B5Line from: center asPoint to: (center add: arrow) asPoint)
			 stroke: Color black;
			 strokeWeight: 3;
			 yourself) ].
space show.


"=== 11. B5Vector: position, velocity and a trail ===
Expected: a trail of dots that starts at the bottom left, goes up and to the right, and falls back down
like a thrown ball (velocity plus gravity, added step by step; the vectors are never changed, new ones are made)."
| space position velocity gravity |
space := B5Space new.
position := B5Vector x: 40 y: 500.
velocity := B5Vector x: 9 y: -22.
gravity := B5Vector x: 0 y: 0.8.
40 timesRepeat: [
	space addChild: (B5Circle new
			 diameter: 10;
			 noStroke;
			 fill: Color red;
			 position: position asPoint;
			 yourself).
	velocity := velocity add: gravity.
	position := position add: velocity ].
space show.


"=== 12. random2D: unit vectors in all directions ===
Expected: 60 short lines out of the center in random directions, all with the same length (a circle of spikes)."
| space center random |
space := B5Space new.
random := B5RandomSource uniformSeed: 5.
center := B5Vector x: 300 y: 300.
60 timesRepeat: [
	| spike |
	spike := (B5Vector random2DUsing: random) mult: 150.
	space addChild: ((B5Line from: center asPoint to: (center add: spike) asPoint)
			 stroke: Color purple;
			 strokeWeight: 2;
			 yourself) ].
space show.


"=== 13. Number helpers: constrain, lerp, smoothstep, map, norm ===
Expected: two lines of dots between the same two corners (bottom left to top right): a straight orange one
(lerp) and a blue S shaped one (smoothstep: slow at both ends, fast in the middle). The Transcript prints the numbers of the other helpers."
| space |
space := B5Space new.
0 to: 50 do: [ :i |
	| t |
	t := i / 50.
	space addChild: (B5Circle new
			 diameter: 6;
			 noStroke;
			 fill: Color orange;
			 position: (50 lerpTo: 550 amount: t) @ (500 lerpTo: 100 amount: t);
			 yourself).
	space addChild: (B5Circle new
			 diameter: 6;
			 noStroke;
			 fill: Color blue;
			 position: (50 + (500 * t)) @ (500 - (400 * (t smoothstepFrom: 0 to: 1)));
			 yourself) ].
Transcript
	show: '15 constrainFrom: 0 to: 10 -> ', (15 constrainFrom: 0 to: 10) printString; cr;
	show: '10 lerpTo: 20 amount: 0.5 -> ', (10 lerpTo: 20 amount: 0.5) printString; cr;
	show: '3 magnitudeWith: 4 -> ', (3 magnitudeWith: 4) printString; cr;
	show: '5 map: #(0 10 0 100) -> ', (5 map: #( 0 10 0 100 )) printString; cr;
	show: '25 norm: #(0 100) -> ', (25 norm: #( 0 100 )) printString; cr.
space show.
