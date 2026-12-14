"Phase 1 playground (style and color). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-01-style-color.md and says what you should see.
 Load the Bloc5 package first. Close the window before running the next block."


"=== 1. strokeJoin: miter / round / bevel ===
Expected: three red outlined triangles, thick stroke. Left corners are sharp (miter),
middle corners are rounded, right corners are cut flat (bevel)."
| space joins |
space := B5Space new.
joins := { B5StrokeJoin miter. B5StrokeJoin round. B5StrokeJoin bevel }.
joins withIndexDo: [ :join :i |
	space addChild: (B5Triangle new
			 v1: (100 + (i * 150)) @ 200;
			 v2: (50 + (i * 150)) @ 300;
			 v3: (150 + (i * 150)) @ 300;
			 fill: Color transparent;
			 stroke: Color red;
			 strokeWeight: 16;
			 strokeJoin: join;
			 yourself) ].
space show.


"=== 2. noStroke, then stroke: brings it back ===
Expected: a yellow rectangle on the left with NO red border (noStroke).
The one on the right has a thick red border (noStroke then stroke: red again)."
| space |
space := B5Space new.
space addChild: (B5Rect new
		 extent: 120 @ 80;
		 fill: Color yellow;
		 strokeWeight: 10;
		 stroke: Color red;
		 noStroke;
		 position: 150 @ 300;
		 yourself).
space addChild: (B5Rect new
		 extent: 120 @ 80;
		 fill: Color yellow;
		 strokeWeight: 10;
		 noStroke;
		 stroke: Color red;
		 position: 400 @ 300;
		 yourself).
space show.


"=== 3. colorMode HSB: a color wheel ===
Expected: a row of 12 circles going through the rainbow (hue 0 to 330)."
| space |
space := B5Space new.
space colorMode: B5ColorMode hsb.
0 to: 11 do: [ :i |
	space addChild: (B5Circle new
			 diameter: 40;
			 fill: (space colorFirst: i * 30 second: 80 third: 90);
			 position: (50 + (i * 45)) @ 300;
			 yourself) ].
space show.


"=== 4. lerpColor: red to blue ===
Expected: 11 squares fading smoothly from red (left) to blue (right)."
| space from to |
space := B5Space new.
from := space colorFirst: 255 second: 0 third: 0.
to := space colorFirst: 0 second: 0 third: 255.
0 to: 10 do: [ :i |
	space addChild: (B5Square new
			 extent: 40 @ 40;
			 fill: (from lerp: to amount: i / 10);
			 position: (60 + (i * 48)) @ 300;
			 yourself) ].
space show.


"=== 5. channel readers and custom ranges (inspect the answers) ===
Expected, in the inspector: hue 120, saturation 100, brightness 100 for pure green in HSB;
red channel 1 for a 0 to 1 RGB mode; lightness 50 for pure red in HSL."
| hsb unit hsl |
hsb := B5ColorMode hsb colorFirst: 120 second: 100 third: 100.
unit := (B5RGBMode maximum: 1) colorFirst: 1 second: 0 third: 0.
hsl := B5ColorMode hsl colorFirst: 0 second: 100 third: 50.
{ hsb asColor. hsb hue. hsb saturation. hsb brightness. unit red. hsl lightness } inspect.


"=== 6. angleMode radians ===
Expected: a blue rectangle turned by 45 degrees (Float pi / 4 radians)."
| space rect |
space := B5Space new.
rect := B5Rect new
	        angleMode: B5AngleMode radians;
	        extent: 160 @ 40;
	        fill: Color blue;
	        position: 300 @ 300;
	        yourself.
rect rotate: Float pi / 4.
space addChild: rect.
space show.


"=== 7. shearX, shearY and applyMatrix ===
Expected: three squares. Left is sheared along x (leans like italics),
middle is sheared along y, right is the same lean as the left one by applyMatrix."
| space |
space := B5Space new.
space addChild: (B5Rect new extent: 100 @ 100; fill: Color green; position: 100 @ 300; shearX: 20; yourself).
space addChild: (B5Rect new extent: 100 @ 100; fill: Color orange; position: 300 @ 300; shearY: 20; yourself).
space addChild: (B5Rect new extent: 100 @ 100; fill: Color magenta; position: 500 @ 300;
	applyMatrixA: 1 b: 0 c: 0.36 d: 1 e: 0 f: 0; yourself).
space show.


"=== 8. transformations are commands (inspect) ===
Expected: the inspector shows 3 commands in the order they were sent:
a B5Rotate 30, a B5Translate 10@0, a B5ShearX 10. resetMatrix empties it."
| rect |
rect := B5Rect new rotate: 30; translate: 10 @ 0; shearX: 10; yourself.
rect transformations inspect.
rect resetMatrix.
rect transformations inspect.


"=== 9. rectMode CORNERS and ellipseMode RADIUS with at:size: ===
Expected: a light blue rectangle from corner 50@50 to corner 300@170,
and an orange circle centered at 450@300 with radius 60 (120 wide)."
| space rect circle |
space := B5Space new.
rect := B5Rect new mode: #corners; fill: Color lightBlue; yourself.
rect at: 50 @ 50 size: 300 @ 170.
circle := B5Circle new mode: #radius; fill: Color orange; yourself.
circle at: 450 @ 300 size: 60.
space addChild: rect; addChild: circle.
space show.


"=== 10. B5Group instead of push / pop ===
Expected: a grey circle top-left stays upright (outside the group).
The red rectangle and the blue circle are rotated together by 15 degrees around the top-left
corner, as ONE group, and the circle keeps its own blue fill."
| space group |
space := B5Space new.
space addChild: (B5Circle new diameter: 30; fill: Color gray; position: 100 @ 100; yourself).
group := B5Group with: {
		         (B5Rect new extent: 80 @ 30; fill: Color red; position: 300 @ 200; yourself).
		         (B5Circle new diameter: 30; fill: Color blue; position: 340 @ 200; yourself) }.
group rotate: 15.
space addChild: group.
space show.


"=== 11. space background: and clear ===
Expected: the window turns dark blue with a white circle, then 2 seconds later
everything is cleared (no shapes, transparent background)."
| space |
space := B5Space new.
space background: (B5ColorMode rgb colorFirst: 10 second: 20 third: 80).
space addChild: (B5Circle new diameter: 100; fill: Color white; position: 300 @ 300; yourself).
space show.
(Delay forSeconds: 2) wait.
space clear.


"=== 12. everything at once: style, color, transforms in a group ===
Expected: a ring of 12 rainbow squares with white bevel-joined borders turning around the center.
It is animated by B5Space>>drawAnimation:, close the window to stop it."
| space ring angle |
space := B5Space new.
space colorMode: B5ColorMode hsb.
ring := B5Group new.
0 to: 11 do: [ :i |
	ring add: (B5Square new
			 extent: 40 @ 40;
			 fill: (space colorFirst: i * 30 second: 80 third: 95);
			 stroke: Color white;
			 strokeWeight: 4;
			 strokeJoin: #bevel;
			 position: (300 + (200 * (i * 30) degreesToRadians cos)) @ (300 + (200 * (i * 30) degreesToRadians sin));
			 yourself) ].
space addChild: ring.
angle := 0.
space frameRate: 30.
space drawAnimation: [
	angle := angle + 1.
	ring resetMatrix.
	ring translate: 300 @ 300.
	ring rotate: angle.
	ring translate: -300 @ -300 ].
space show.
