"
Examples of Phase 1: stroke style, colors, color modes, angle modes, shear and matrix, positioning modes and groups. Each method opens a B5Space.
"
Class {
	#name : 'B5StyleExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5StyleExamples >> exampleAngleModeRadians [

	<script: 'self new exampleAngleModeRadians'>
	| space rect |
	space := B5Space new.
	rect := B5Rect new
		        angleMode: B5AngleMode radians;
		        extent: 120 @ 40;
		        position: 300 @ 300;
		        yourself.
	rect rotate: Float pi / 4.
	space addChild: rect.
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleApplyMatrix [

	<script: 'self new exampleApplyMatrix'>
	| space |
	space := B5Space new.
	space addChild: (B5Rect new
			 extent: 100 @ 100;
			 fill: Color orange;
			 position: 200 @ 200;
			 applyMatrixA: 1 b: 0 c: 0.5 d: 1 e: 0 f: 0;
			 yourself).
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleColorModeHSB [

	<script: 'self new exampleColorModeHSB'>
	| space |
	space := B5Space new.
	space colorMode: B5ColorMode hsb.
	0 to: 11 do: [ :i |
		space addChild: (B5Circle new
				 diameter: 40;
				 fill: (space colorFirst: i * 30 second: 80 third: 90);
				 position: (50 + (i * 45)) @ 300;
				 yourself) ].
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleGroupInsteadOfPushPop [

	<script: 'self new exampleGroupInsteadOfPushPop'>
	| space group |
	space := B5Space new.
	"this circle is outside the group: it is not rotated"
	space addChild: (B5Circle new
			 diameter: 30;
			 fill: Color gray;
			 position: 100 @ 100;
			 yourself).
	group := B5Group with: {
			         (B5Rect new
				          extent: 80 @ 30;
				          fill: Color red;
				          position: 300 @ 300;
				          yourself).
			         (B5Circle new
				          diameter: 30;
				          fill: Color blue;
				          position: 340 @ 300;
				          yourself) }.
	group rotate: 15.
	space addChild: group.
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleLerpColor [

	<script: 'self new exampleLerpColor'>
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
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleModesCornersAndRadius [

	<script: 'self new exampleModesCornersAndRadius'>
	| space rect circle |
	space := B5Space new.
	rect := B5Rect new
		        mode: #corners;
		        fill: Color lightBlue;
		        yourself.
	rect at: 50 @ 50 size: 250 @ 120.
	circle := B5Circle new
		          mode: #radius;
		          fill: Color orange;
		          yourself.
	circle at: 400 @ 300 size: 60.
	space addChild: rect; addChild: circle.
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleNoStroke [

	<script: 'self new exampleNoStroke'>
	| space |
	space := B5Space new.
	space addChild: (B5Rect new
			 extent: 120 @ 80;
			 fill: Color yellow;
			 strokeWeight: 10;
			 stroke: Color red;
			 noStroke;
			 position: 300 @ 300;
			 yourself).
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleShear [

	<script: 'self new exampleShear'>
	| space |
	space := B5Space new.
	space addChild: (B5Rect new
			 extent: 100 @ 100;
			 fill: Color green;
			 position: 200 @ 200;
			 shearX: 20;
			 yourself).
	space show
]

{ #category : 'examples' }
B5StyleExamples >> exampleStrokeJoin [

	<script: 'self new exampleStrokeJoin'>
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
	space show
]
