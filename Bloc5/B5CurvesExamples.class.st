"
Examples of Phase 2: rounded rectangle, regular polygon, star, bezier, spline, stroke caps and the shape factory. Each method opens a B5Space.
"
Class {
	#name : 'B5CurvesExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5CurvesExamples >> exampleBezier [

	<script: 'self new exampleBezier'>
	| space bezier |
	space := B5Space new.
	bezier := B5Bezier
		          anchor1: 50 @ 300
		          control1: 100 @ 50
		          control2: 300 @ 50
		          anchor2: 350 @ 300.
	bezier stroke: Color red; strokeWeight: 4.
	space addChild: bezier.
	"the point and tangent of the curve at the middle, as bezierPoint and bezierTangent"
	space addChild: (B5Circle new
			 diameter: 12;
			 fill: Color blue;
			 position: (bezier pointAt: 0.5);
			 yourself).
	space show
]

{ #category : 'examples' }
B5CurvesExamples >> exampleRegularPolygons [

	<script: 'self new exampleRegularPolygons'>
	| space |
	space := B5Space new.
	#( 3 5 6 8 ) withIndexDo: [ :sides :index |
		space addChild: ((B5RegularPolygon sides: sides radius: 50)
				 fill: Color orange;
				 position: index * 120 @ 150;
				 yourself) ].
	space show
]

{ #category : 'examples' }
B5CurvesExamples >> exampleRoundedRects [

	<script: 'self new exampleRoundedRects'>
	| space |
	space := B5Space new.
	space addChild: (B5RoundedRect new
			 extent: 140 @ 80;
			 cornerRadius: 20;
			 fill: Color lightBlue;
			 position: 150 @ 150;
			 yourself).
	space addChild: (B5RoundedRect new
			 extent: 140 @ 80;
			 topLeft: 0 topRight: 40 bottomRight: 0 bottomLeft: 40;
			 fill: Color lightGreen;
			 position: 350 @ 150;
			 yourself).
	space show
]

{ #category : 'examples' }
B5CurvesExamples >> exampleShapeFactory [

	<script: 'self new exampleShapeFactory'>
	| space |
	space := B5Space new.
	#( star regularPolygon roundedRect circle ) withIndexDo: [ :kind :index |
		space addChild: ((B5ShapeFactory named: kind)
				 fill: Color purple;
				 position: index * 120 @ 150;
				 yourself) ].
	space show
]

{ #category : 'examples' }
B5CurvesExamples >> exampleSplineCurveDetail [

	<script: 'self new exampleSplineCurveDetail'>
	| space points |
	space := B5Space new.
	points := { 50 @ 300. 150 @ 100. 250 @ 300. 350 @ 100. 450 @ 300 }.
	"a few pieces gives a visible polyline, many pieces a smooth curve"
	space addChild: ((B5Spline points: points)
			 curveDetail: 2;
			 stroke: Color gray;
			 yourself).
	space addChild: ((B5Spline points: points)
			 curveDetail: 30;
			 stroke: Color red;
			 strokeWeight: 3;
			 yourself).
	space show
]

{ #category : 'examples' }
B5CurvesExamples >> exampleStarsAndCaps [

	<script: 'self new exampleStarsAndCaps'>
	| space |
	space := B5Space new.
	space addChild: ((B5Star points: 7 outerRadius: 80 innerRadius: 35)
			 fill: Color yellow;
			 stroke: Color black;
			 strokeWeight: 3;
			 position: 150 @ 200;
			 yourself).
	{ B5StrokeCap round. B5StrokeCap square. B5StrokeCap project } withIndexDo: [ :cap :index |
		space addChild: ((B5Line from: 300 @ (index * 60 + 100) to: 450 @ (index * 60 + 100))
				 stroke: Color red;
				 strokeWeight: 24;
				 strokeCap: cap;
				 yourself) ].
	space show
]
