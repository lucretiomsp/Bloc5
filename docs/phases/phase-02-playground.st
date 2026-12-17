"Phase 2 playground (missing 2D shapes). Paste in a Pharo Playground, select ONE block, Do it (Cmd+D).
 Each block shows one feature of docs/phases/phase-02-shapes.md and says what you should see.
 Load the Bloc5 package first. Close the window before running the next block.
 Shapes are placed by their CENTER (the default mode), like circles."


"=== 1. B5RoundedRect: one radius, and a radius per corner ===
Expected: left, a light blue rectangle with all four corners rounded (radius 25).
Right, a light green one with only two opposite corners rounded (top right and bottom left, radius 40)."
| space |
space := B5Space new.
space addChild: (B5RoundedRect new
		 extent: 180 @ 110;
		 cornerRadius: 25;
		 fill: Color lightBlue;
		 position: 150 @ 200;
		 yourself).
space addChild: (B5RoundedRect new
		 extent: 180 @ 110;
		 topLeft: 0 topRight: 40 bottomRight: 0 bottomLeft: 40;
		 fill: Color lightGreen;
		 position: 400 @ 200;
		 yourself).
space show.


"=== 2. B5RegularPolygon: sides:radius: ===
Expected: a row of orange polygons with 3, 5, 6 and 8 sides (triangle, pentagon, hexagon, octagon),
each with a dark outline."
| space |
space := B5Space new.
#( 3 5 6 8 ) withIndexDo: [ :sides :index |
	space addChild: ((B5RegularPolygon sides: sides radius: 50)
			 fill: Color orange;
			 stroke: Color black;
			 strokeWeight: 2;
			 position: index * 110 @ 200;
			 yourself) ].
space show.


"=== 3. B5Star: points:outerRadius:innerRadius: ===
Expected: three yellow stars. 5 points and a deep notch, 7 points and a shallow notch,
12 points that look like a gear."
| space |
space := B5Space new.
{ B5Star points: 5 outerRadius: 70 innerRadius: 25.
  B5Star points: 7 outerRadius: 70 innerRadius: 50.
  B5Star points: 12 outerRadius: 70 innerRadius: 55 } withIndexDo: [ :star :index |
	space addChild: (star
			 fill: Color yellow;
			 stroke: Color black;
			 strokeWeight: 3;
			 position: index * 150 @ 200;
			 yourself) ].
space show.


"=== 4. B5Bezier with bezierPoint and bezierTangent ===
Expected: a red curve from the bottom left to the bottom right that rises like a hill.
Gray lines join each anchor to its control point. Blue dots lie ON the curve (t = 0, 0.25 ... 1).
A green line at the middle of the curve is the tangent: it must just touch the curve there."
| space bezier middle tangent |
space := B5Space new.
bezier := B5Bezier anchor1: 50 @ 400 control1: 100 @ 100 control2: 500 @ 100 anchor2: 550 @ 400.
bezier stroke: Color red; strokeWeight: 4.
space addChild: ((B5Line from: 50 @ 400 to: 100 @ 100) stroke: Color gray; yourself).
space addChild: ((B5Line from: 550 @ 400 to: 500 @ 100) stroke: Color gray; yourself).
space addChild: bezier.
#( 0 0.25 0.5 0.75 1 ) do: [ :t |
	space addChild: (B5Circle new
			 diameter: 14;
			 fill: Color blue;
			 position: (bezier pointAt: t);
			 yourself) ].
middle := bezier pointAt: 0.5.
tangent := (bezier tangentAt: 0.5) normalized * 80.
space addChild: ((B5Line from: middle - tangent to: middle + tangent) stroke: Color green; strokeWeight: 3; yourself).
space show.


"=== 5. B5CubicBezier: the numbers behind bezierPoint ===
Expected: nothing is drawn. Look at the Transcript: the middle of a cubic from 0 to 30 is 15,
and the points of a bezier from (0,0) to (100,0) with high controls."
| cubic curve |
cubic := B5CubicBezier a: 0 b: 10 c: 20 d: 30.
Transcript show: 'bezierPoint at 0.5: ', (cubic pointAt: 0.5) printString; cr.
curve := B5CubicBezier a: 0 @ 0 b: 0 @ 80 c: 100 @ 80 d: 100 @ 0.
#( 0 0.25 0.5 0.75 1 ) do: [ :t |
	Transcript show: 't=', t printString, ' point ', (curve pointAt: t) printString, ' tangent ', (curve tangentAt: t) printString; cr ].


"=== 6. B5Spline and curveDetail ===
Expected: the same five points twice. A gray spline with curveDetail 2 (angular, a few straight pieces)
and a red one with curveDetail 30 (smooth) on top of it. Dots mark the five points."
| space points |
space := B5Space new.
points := { 50 @ 400. 150 @ 150. 300 @ 400. 450 @ 150. 550 @ 400 }.
space addChild: ((B5Spline points: points) curveDetail: 2; stroke: Color gray; strokeWeight: 3; yourself).
space addChild: ((B5Spline points: points) curveDetail: 30; stroke: Color red; strokeWeight: 3; yourself).
points do: [ :each |
	space addChild: (B5Circle new diameter: 10; fill: Color black; position: each; yourself) ].
space show.


"=== 7. strokeCap: round, square, project ===
Expected: three thick red lines with the same start and end points (the thin black ticks).
Top: round ends that go past the ticks. Middle: SQUARE, flat ends exactly at the ticks (Bloc5 default).
Bottom: PROJECT, flat ends that go half the weight past the ticks."
| space |
space := B5Space new.
{ B5StrokeCap round. B5StrokeCap square. B5StrokeCap project } withIndexDo: [ :cap :index |
	| y |
	y := index * 100 + 100.
	space addChild: ((B5Line from: 150 @ y to: 450 @ y)
			 stroke: Color red;
			 strokeWeight: 40;
			 strokeCap: cap;
			 yourself).
	space addChild: (B5Rect new mode: #corner; fill: Color black; at: 149 @ (y - 30) size: 2 @ 60; yourself).
	space addChild: (B5Rect new mode: #corner; fill: Color black; at: 449 @ (y - 30) size: 2 @ 60; yourself) ].
space show.


"=== 8. strokeCap: with a symbol ===
Expected: two short thick lines. The left one has round ends, the right one has projecting flat ends.
Symbols and objects are the same thing: #round is B5StrokeCap round."
| space |
space := B5Space new.
space addChild: ((B5Line from: 100 @ 300 to: 250 @ 300) stroke: Color blue; strokeWeight: 30; strokeCap: #round; yourself).
space addChild: ((B5Line from: 350 @ 300 to: 500 @ 300) stroke: Color blue; strokeWeight: 30; strokeCap: #project; yourself).
space show.


"=== 9. B5ShapeFactory: shapes from a name ===
Expected: four purple shapes in a row, made only from their names: star, regular polygon, rounded rect and circle.
The Transcript lists every kind of shape the factory knows."
| space |
space := B5Space new.
#( star regularPolygon roundedRect circle ) withIndexDo: [ :kind :index |
	space addChild: ((B5ShapeFactory named: kind)
			 fill: Color purple;
			 position: index * 120 @ 200;
			 yourself) ].
Transcript show: 'kinds: ', B5ShapeFactory kinds printString; cr.
space show.
