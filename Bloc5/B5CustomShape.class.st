"
I am a freeform shape: a list of B5Subpath drawn together (an outline with holes, a strip of triangles, a set of lines, a cloud of points...). I am what B5ShapeBuilder answers at endShape, the product of the p5js beginShape ... endShape pattern.

The coordinates of the subpaths are the coordinates of my parent (as in p5js, vertices are given in canvas coordinates): I am placed at 0@0 and sized to hold my points. I am an open shape so I have stroke, strokeWeight and strokeCap:, and as a closed outline can be filled I also answer fill:. By default I am not filled and the stroke is black and 2 wide.

Usage:
```
| builder |
builder := B5ShapeBuilder new.
builder beginShape; vertex: 50 @ 50; vertex: 150 @ 50; vertex: 100 @ 150.
builder endShape: #close
```
"
Class {
	#name : 'B5CustomShape',
	#superclass : 'B5OpenShape',
	#instVars : [
		'subpaths'
	],
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'instance creation' }
B5CustomShape class >> subpaths: aCollectionOfSubpaths [

	^ self new subpaths: aCollectionOfSubpaths; yourself
]

{ #category : 'initialization' }
B5CustomShape >> initialize [

	super initialize.
	self style
		stroke: Color black;
		strokeWeight: 2.
	subpaths := #(  ).
	self refreshGeometry
]

{ #category : 'geometry' }
B5CustomShape >> refreshGeometry [

	| pathGeometry bounds |
	pathGeometry := B5PathGeometry subpaths: subpaths.
	bounds := pathGeometry geometryBounds.
	self
		geometry: pathGeometry;
		extent: bounds corner.
	self buildOpenPathBorder
]

{ #category : 'accessing' }
B5CustomShape >> subpaths [

	^ subpaths
]

{ #category : 'accessing' }
B5CustomShape >> subpaths: aCollectionOfSubpaths [

	subpaths := aCollectionOfSubpaths asArray.
	self refreshGeometry
]
