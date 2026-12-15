"
I am the default kind, p5js beginShape() with no argument: the vertices are one path, which endShape leaves open or closes. The contours (beginContour/endContour) are holes: they are always closed and go the opposite way round to the outline, so a fill leaves them empty.
"
Class {
	#name : 'B5PathKind',
	#superclass : 'B5ShapeKind',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'accessing' }
B5PathKind class >> kindName [

	^ #path
]

{ #category : 'testing' }
B5PathKind >> allowsContours [

	^ true
]

{ #category : 'testing' }
B5PathKind >> allowsCurves [

	^ true
]

{ #category : 'building' }
B5PathKind >> subpathsFrom: aCollectionOfContours ending: aShapeEnding [

	| filled outline |
	filled := aCollectionOfContours reject: #isEmpty.
	filled ifEmpty: [ ^ #(  ) ].
	outline := aShapeEnding finish: (B5Subpath open: filled first).
	^ { outline } , (filled allButFirst collect: [ :each |
			  | hole |
			  hole := B5Subpath closed: each.
			  (hole signedArea * outline signedArea) > 0
				  ifTrue: [ hole reversed ]
				  ifFalse: [ hole ] ])
]
