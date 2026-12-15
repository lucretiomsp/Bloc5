"
""A trait providing per-object stroke-cap style for open-path shapes
(B5Line, B5Curve, B5Bezier, B5Spline, B5Arc). Composing classes must implement
refreshGeometry and capStyle, and answer stroke, strokeWeight and strokeJoin.

The cap is a B5StrokeCap (Strategy) that configures Bloc's border builder:
B5RoundCap -> capRound, B5SquareCap -> capButt, B5ProjectCap -> capSquare.
Default is B5SquareCap (p5.js defaults to ROUND, a deliberate deviation).

Note: Bloc silently ignores cap style unless outskirts: is set, so
buildOpenPathBorder sets outskirts: BlOutskirts centered.""
"
Trait {
	#name : 'B5OpenPathStroke',
	#category : 'Bloc5-Traits',
	#package : 'Bloc5',
	#tag : 'Traits'
}

{ #category : 'API - painting settings' }
B5OpenPathStroke >> buildOpenPathBorder [
	| builder |
	builder := BlBorder builder
		paint: self stroke;
		width: self strokeWeight;
		yourself.
	self capStyle applyTo: builder.
	self strokeJoin applyTo: builder.
	self border: builder build.
	self outskirts: BlOutskirts centered
]

{ #category : 'API - painting settings' }
B5OpenPathStroke >> strokeCap: aCapOrSymbol [
	"p5js strokeCap(cap): a B5StrokeCap, or #round #square #project"

	self capStyle: aCapOrSymbol asB5StrokeCap.
	self refreshGeometry
]
