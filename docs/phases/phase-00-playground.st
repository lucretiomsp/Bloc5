"Phase 0 playground. Paste in a Pharo Playground, select a block, Do it (Cmd+D).
 Each block checks one fix from docs/phases/phase-00-stabilize.md.
 Load the Bloc5 package first."

"=== 1. B5Line>>endPoint: no longer pops up 'CHanged end point' ===
Expected: red line grows to the right, NO inform popup."
| space line |
space := B5Space new.
line := B5Line from: 50 @ 50 to: 100 @ 50.
line stroke: Color red; strokeWeight: 6.
space addChild: line.
space show.
line endPoint: 300 @ 120.
line endPoint: 350 @ 200.


"=== 2. B5Curve keeps stroke / weight / cap (before: always blue, weight 3) ===
Expected: left curve = default blue, weight 3. Middle = thick red.
Right = thick green with round caps (ends are rounded)."
| space default red green |
space := B5Space new.
default := B5Curve p1: 20 @ 200 p2: 80 @ 120 p3: 160 @ 220 p4: 220 @ 140.
red := (B5Curve p1: 270 @ 200 p2: 330 @ 120 p3: 410 @ 220 p4: 470 @ 140)
	       stroke: Color red;
	       strokeWeight: 8;
	       yourself.
green := B5Curve p1: 520 @ 200 p2: 580 @ 120 p3: 660 @ 220 p4: 720 @ 140.
green stroke: Color green; strokeWeight: 16; strokeCap: #round.
space addChild: default; addChild: red; addChild: green.
space show.


"=== 3. B5Text>>fontSize: keeps textColor (before: forced orange) ===
Expected: text is red (not orange), size 49 then resized to 30 stays red."
| space tx |
space := B5Space new.
tx := B5Text new
	      text: 'Hola Amigo';
	      fill: Color red;
	      fontSize: 49;
	      yourself.
space addChild: tx.
space show.
tx fontSize: 30.


"=== 4. B5Point no longer shadows BlElement>>position ===
Expected: black dot at 200@150 (size 20) and a blue one at 300@150.
Inspect: 'p position' answers a Point, and B5Point has no #position ivar."
| space p q |
space := B5Space new.
p := B5Point new pointSize: 20; position: 200 @ 150; yourself.
q := B5Point new pointSize: 20; position: 300 @ 150; fill: Color blue; yourself.
space addChild: p; addChild: q.
space show.
{ p position. (B5Point instVarNames includes: #position) }.   "print it -> {(200@150). false}"


"=== 5. Point>>isHitAt: now returns its result (before: answered the receiver) ===
Print it each line. Expected: true, false."
{ (100 @ 100) isHitAt: 102 @ 102. (100 @ 100) isHitAt: 150 @ 150 }.


"=== 6. B5Rect geometry (test fix) ===
Expected: true"
(B5Rect new geometry class = (BlElement new geometry: BlRectangleGeometry new) geometry class).


"=== 7. Default cap is #square (deliberate deviation from p5's ROUND) ===
Expected: #square"
(B5Line from: 0 @ 0 to: 100 @ 0) capStyle.


"=== 8. B5Image from a temp PNG (no hard-coded path) ===
Expected: red 80x40 image shows at 50@50, sourceForm extent 80@40."
| space file form img |
form := Form extent: 80 @ 40 depth: 32.
form fillColor: Color red.
file := FileReference newTempFilePrefix: 'b5image' suffix: '.png'.
file binaryWriteStreamDo: [ :s | PNGReadWriter putForm: form onStream: s ].
space := B5Space new.
img := B5Image fromFilePath: file fullName.
img position: 50 @ 50.
space addChild: img.
space show.
img sourceForm extent.   "print it -> (80@40)"


"=== 9. Run the phase 0 tests ===
Expected: all green."
| suite |
suite := TestSuite named: 'Bloc5 phase 0'.
{ B5ImageTests. B5ShapesTests. B5StrokeCapTests. B5LineTests. B5PointTests }
	do: [ :each | suite addTests: each suite tests ].
suite run.   "print it"
