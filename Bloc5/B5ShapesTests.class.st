Class {
	#name : 'B5ShapesTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5ShapesTests >> testB5CircleBorder [

	| ncCircle |
	ncCircle := B5Circle new strokeWeight: 5; stroke: Color red.
	self assert: ncCircle border width equals: 5.
	self assert: ncCircle border paint color equals: Color red
]

{ #category : 'tests' }
B5ShapesTests >> testB5CircleCreation [

	| blocEllipse ncEllipse |
	blocEllipse := BlElement new geometry: BlCircleGeometry new.

	ncEllipse := B5Circle new.
	self assert: blocEllipse geometry equals: ncEllipse geometry
]

{ #category : 'tests' }
B5ShapesTests >> testB5CircleDiameter [

	| ncCircle |
	ncCircle := B5Circle new diameter: 30.
	self assert: ncCircle diameter equals: 30 
]

{ #category : 'tests' }
B5ShapesTests >> testB5LineCreation [

	| blocLine ncLine |
	blocLine := BlElement new
		            border: (BlBorder paint: Color lightGreen width: 3);
		            geometry:
			            (BlLineGeometry new from: 10 @ 10 to: 200 @ 100);
		            outskirts: BlOutskirts centered.

	ncLine := (B5Line from: 10 @ 10 to: 200 @ 100)
		          border: (BlBorder paint: Color lightGreen width: 3);
		          outskirts: BlOutskirts centered.
	self assert: blocLine geometry  equals: ncLine geometry.

	self assert: blocLine outskirts  equals: ncLine outskirts .
	self assert: blocLine border  equals: ncLine border.
]

{ #category : 'tests' }
B5ShapesTests >> testB5RectCreation [

	| blocRect ncRect |
	blocRect := BlElement new geometry: BlRectangleGeometry new.

	ncRect := B5Rect new.
	self assert: ncRect geometry class equals: blocRect geometry class
]

{ #category : 'tests' }
B5ShapesTests >> testRotate [


	| tri |
	tri := B5Triangle new.
	tri rotate: 15.
	tri rotate: 15.
	self assert: tri transformations size equals: 2
]
