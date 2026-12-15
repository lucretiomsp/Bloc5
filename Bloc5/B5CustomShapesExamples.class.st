"
Examples of Phase 3: custom shapes with B5ShapeBuilder (the p5js beginShape ... endShape). Each method opens a B5Space.
"
Class {
	#name : 'B5CustomShapesExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5CustomShapesExamples >> exampleAll [
	"Every custom shape of Phase 3 in one space: the kinds in the top row, then open and closed paths, a contour, a bezier blob and a spline wave"

	<script: 'self new exampleAll'>
	| space builder kinds |
	space := B5Space new.
	builder := B5ShapeBuilder new.
	kinds := {
		#points -> { 20 @ 20. 40 @ 50. 20 @ 80 }.
		#lines -> { 70 @ 20. 120 @ 40. 70 @ 70. 120 @ 90 }.
		#triangles -> { 150 @ 20. 200 @ 20. 175 @ 70. 210 @ 30. 260 @ 30. 235 @ 80 }.
		#triangleFan -> { 330 @ 60. 290 @ 20. 300 @ 100. 360 @ 100. 380 @ 30 }.
		#triangleStrip -> { 410 @ 20. 410 @ 100. 450 @ 20. 450 @ 100. 490 @ 20. 490 @ 100 }.
		#quads -> { 520 @ 20. 570 @ 20. 570 @ 70. 520 @ 70 }.
		#quadStrip -> { 600 @ 20. 600 @ 100. 650 @ 40. 650 @ 80. 700 @ 20. 700 @ 100 } }.
	kinds do: [ :each |
		builder beginShape: each key.
		each value do: [ :point | builder vertex: point ].
		space addChild: (builder endShape
				 fill: Color yellow;
				 stroke: Color black;
				 yourself) ].
	"open and closed path"
	builder beginShape.
	builder vertex: 30 @ 140; vertex: 130 @ 140; vertex: 80 @ 240.
	space addChild: builder endShape.
	builder beginShape.
	builder vertex: 160 @ 140; vertex: 260 @ 140; vertex: 210 @ 240.
	space addChild: ((builder endShape: #close) fill: Color green; yourself).
	"a frame with a hole"
	builder beginShape.
	builder vertex: 290 @ 140; vertex: 420 @ 140; vertex: 420 @ 240; vertex: 290 @ 240.
	builder beginContour.
	builder vertex: 320 @ 165; vertex: 390 @ 165; vertex: 390 @ 215; vertex: 320 @ 215.
	builder endContour.
	space addChild: ((builder endShape: #close) fill: Color orange; yourself).
	"a bezier blob"
	builder beginShape.
	builder vertex: 450 @ 190.
	builder bezierVertex: 450 @ 120 control2: 600 @ 120 anchor: 600 @ 190.
	builder bezierVertex: 600 @ 260 control2: 450 @ 260 anchor: 450 @ 190.
	space addChild: ((builder endShape: #close) fill: Color lightBlue; stroke: Color blue; yourself).
	"a spline wave"
	builder beginShape.
	#( 30 130 230 330 430 530 630 ) withIndexDo: [ :x :index |
		builder splineVertex: x @ (index odd ifTrue: [ 300 ] ifFalse: [ 380 ]) ].
	space addChild: ((builder endShape) stroke: Color red; strokeWeight: 4; yourself).
	space show
]

{ #category : 'examples' }
B5CustomShapesExamples >> exampleBezierAndSplineVertices [

	<script: 'self new exampleBezierAndSplineVertices'>
	| space builder blob wave |
	space := B5Space new.
	builder := B5ShapeBuilder new.
	"a blob: a bezier vertex joins the two sides"
	builder beginShape.
	builder vertex: 60 @ 150.
	builder bezierVertex: 60 @ 20 control2: 240 @ 20 anchor: 240 @ 150.
	builder bezierVertex: 240 @ 280 control2: 60 @ 280 anchor: 60 @ 150.
	blob := builder endShape: #close.
	blob fill: Color lightBlue; stroke: Color blue.
	"a wave: spline vertices go through every point"
	builder beginShape.
	#( 300 380 460 540 620 ) withIndexDo: [ :x :index |
		builder splineVertex: x @ (index odd ifTrue: [ 100 ] ifFalse: [ 200 ]) ].
	wave := builder endShape.
	wave stroke: Color red; strokeWeight: 4.
	space addChild: blob; addChild: wave.
	space show
]

{ #category : 'examples' }
B5CustomShapesExamples >> exampleContour [

	<script: 'self new exampleContour'>
	| space builder frame |
	space := B5Space new.
	builder := B5ShapeBuilder new.
	builder beginShape.
	builder vertex: 50 @ 50; vertex: 350 @ 50; vertex: 350 @ 250; vertex: 50 @ 250.
	builder beginContour.
	builder vertex: 120 @ 100; vertex: 280 @ 100; vertex: 280 @ 200; vertex: 120 @ 200.
	builder endContour.
	frame := builder endShape: #close.
	frame fill: Color orange.
	space addChild: frame.
	space show
]

{ #category : 'examples' }
B5CustomShapesExamples >> exampleKinds [

	<script: 'self new exampleKinds'>
	| space builder |
	space := B5Space new.
	builder := B5ShapeBuilder new.
	"points, lines, triangles, triangle fan, triangle strip, quads and quad strip, side by side"
	{
		#points -> { 20 @ 20. 40 @ 60. 20 @ 100 }.
		#lines -> { 80 @ 20. 140 @ 40. 80 @ 80. 140 @ 100 }.
		#triangles -> { 180 @ 20. 230 @ 20. 205 @ 70. 240 @ 30. 290 @ 30. 265 @ 80 }.
		#triangleFan -> { 100 @ 200. 40 @ 160. 70 @ 250. 130 @ 250. 160 @ 160 }.
		#triangleStrip -> { 200 @ 160. 200 @ 260. 250 @ 160. 250 @ 260. 300 @ 160. 300 @ 260 }.
		#quads -> { 340 @ 20. 400 @ 20. 400 @ 80. 340 @ 80 }.
		#quadStrip -> { 340 @ 160. 340 @ 260. 400 @ 180. 400 @ 240. 460 @ 160. 460 @ 260 } }
		do: [ :each |
			builder beginShape: each key.
			each value do: [ :point | builder vertex: point ].
			space addChild: (builder endShape
					 fill: Color yellow;
					 stroke: Color black;
					 yourself) ].
	space show
]

{ #category : 'examples' }
B5CustomShapesExamples >> exampleOpenAndClosed [

	<script: 'self new exampleOpenAndClosed'>
	| space builder open closed |
	space := B5Space new.
	builder := B5ShapeBuilder new.
	builder beginShape.
	builder vertex: 50 @ 50; vertex: 150 @ 50; vertex: 100 @ 150.
	open := builder endShape.
	builder beginShape.
	builder vertex: 250 @ 50; vertex: 350 @ 50; vertex: 300 @ 150.
	closed := builder endShape: #close.
	closed fill: Color green.
	space addChild: open; addChild: closed.
	space show
]
