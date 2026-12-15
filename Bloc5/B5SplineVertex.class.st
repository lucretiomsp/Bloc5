"
I am a vertex a Catmull-Rom spline passes through, p5js **splineVertex(x, y)**. Consecutive spline vertices form one smooth curve through all of them (like B5Spline).
"
Class {
	#name : 'B5SplineVertex',
	#superclass : 'B5PointVertex',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'visiting' }
B5SplineVertex >> acceptVisitor: aVisitor [

	^ aVisitor visitSplineVertex: self
]
