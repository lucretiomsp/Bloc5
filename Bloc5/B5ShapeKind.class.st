"
I am the abstract Strategy for what the vertices between beginShape and endShape mean, a la p5js **beginShape(kind)**.

Pattern: **Strategy** (Factory Method named: as in B5StrokeCap). Given the sampled points of the shape I answer the list of B5Subpath to draw. A kind that groups vertices (triangles, quads...) is a B5PrimitiveKind; the default kind, a free path, is B5PathKind.

p5js mapping (kindName): #path (the default, POLYGON), #points, #lines, #triangles, #triangleFan, #triangleStrip, #quads, #quadStrip.

Hooks for the builder: allowsContours (beginContour is only meaningful for a path), allowsCurves (bezierVertex and splineVertex too), and configure: to adapt the finished shape (points need a round cap).
"
Class {
	#name : 'B5ShapeKind',
	#superclass : 'Object',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'testing' }
B5ShapeKind class >> isAbstractKind [

	^ self == B5ShapeKind
]

{ #category : 'accessing' }
B5ShapeKind class >> kindName [
	"The p5js-like name of this kind, a symbol"

	^ self subclassResponsibility
]

{ #category : 'accessing' }
B5ShapeKind class >> kindNames [

	^ (self concreteKinds collect: #kindName) asSortedCollection asArray
]

{ #category : 'instance creation' }
B5ShapeKind class >> named: aSymbol [
	"Factory Method: a new kind whose kindName is aSymbol"

	^ (self concreteKinds detect: [ :each | each kindName == aSymbol ] ifNone: [ self error: 'Unknown shape kind: ' , aSymbol printString ]) new
]

{ #category : 'private' }
B5ShapeKind class >> concreteKinds [

	^ self allSubclasses reject: #isAbstractKind
]

{ #category : 'comparing' }
B5ShapeKind >> = anObject [

	^ self class == anObject class
]

{ #category : 'testing' }
B5ShapeKind >> allowsContours [
	"Whether beginContour makes sense for me"

	^ false
]

{ #category : 'testing' }
B5ShapeKind >> allowsCurves [
	"Whether bezierVertex and splineVertex make sense for me"

	^ false
]

{ #category : 'converting' }
B5ShapeKind >> asB5ShapeKind [

	^ self
]

{ #category : 'applying' }
B5ShapeKind >> configure: aCustomShape [
	"Adapt the finished shape to me. Nothing by default"

]

{ #category : 'comparing' }
B5ShapeKind >> hash [

	^ self class hash
]

{ #category : 'accessing' }
B5ShapeKind >> kindName [

	^ self class kindName
]

{ #category : 'building' }
B5ShapeKind >> subpathsFrom: aCollectionOfContours ending: aShapeEnding [
	"The B5Subpath to draw. aCollectionOfContours holds the sampled points of the shape (first) and of its contours (the others)"

	^ self subclassResponsibility
]
