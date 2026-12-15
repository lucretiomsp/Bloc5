"
Super class for all high level classe with shapes a la p5js.

## Style API (p5.js-style), Phase 1
A shape owns a B5Style (fill, stroke, strokeWeight, strokeJoin, colorMode).

  fill: aColor           - fill, accepts a Color or a B5Color
  noFill                 - transparent fill
  stroke: aColor         - stroke color
  noStroke               - transparent stroke
  strokeWeight: n        - stroke width
  strokeJoin: aJoin      - B5StrokeJoin miter, round or bevel (or #miter #round #bevel)
  colorMode: aMode       - B5ColorMode rgb, hsb or hsl

## Transformation API (p5.js-style)
Provided by the trait B5Transformable (shared with B5Group). Each call adds a
B5Transformation command to a B5TransformStack, replayed by updateTransform.
Transforms compose in the order messages are sent (not a fixed TRS order).

  translate: aPoint      - shift by aPoint
  rotate: angle          - rotate, unit given by angleMode (degrees by default)
  scale: aNumberOrPoint  - scale uniformly or per-axis
  shearX: angle          - shear along x
  shearY: angle          - shear along y
  applyMatrixA:b:c:d:e:f: - arbitrary 2D matrix
  resetMatrix            - clear all transforms back to identity
  angleMode: aMode       - B5AngleMode degrees or radians

Origin is top-left, matching p5's coordinate system.
Children transform with their parent automatically (Bloc scene graph): there is
no push/pop, group shapes in a B5Group instead.

## Positioning
mode: #center #corner #radius #corners (B5Mode Strategy), then at: aPoint size: aSizeOrPoint
mirrors rect(x, y, w, h) in that mode.
"
Class {
	#name : 'B5Shape',
	#superclass : 'BlElement',
	#traits : 'B5EventHandler + B5OnePointPosition + B5Transformable',
	#classTraits : 'B5EventHandler classTrait + B5OnePointPosition classTrait + B5Transformable classTrait',
	#instVars : [
		'mode',
		'style'
	],
	#classVars : [
		'ModesDictionary'
	],
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'testing' }
B5Shape class >> isAbstractShape [
	"An abstract shape is never created by B5ShapeFactory"

	^ self == B5Shape
]

{ #category : 'accessing' }
B5Shape class >> kindName [
	"The p5js-like name of this kind of shape: B5RegularPolygon answers #regularPolygon. B5ShapeFactory finds the class by it"

	| className |
	className := self name allButFirst: 2.
	^ ((className copyFrom: 1 to: 1) asLowercase , className allButFirst) asSymbol
]

{ #category : 'class initialization' }
B5Shape class >> initialize [ 


self setModes
]

{ #category : 'class initialization' }
B5Shape class >> setModes [

	ModesDictionary := Dictionary new.
	ModesDictionary at: #center put: B5ModeCenter.
	ModesDictionary at: #corner put: B5ModeCorner.
	ModesDictionary at: #radius put: B5ModeRadius.
	ModesDictionary at: #corners put: B5ModeCorners
]

{ #category : 'positioning' }
B5Shape >> at: aPoint size: aSizeOrPoint [
	"p5js rect(x, y, w, h) / ellipse(x, y, w, h): place and size the shape according to its mode. In #corners mode the second argument is the opposite corner, in #radius mode it is half of the size"

	self mode place: self at: aPoint size: aSizeOrPoint
]

{ #category : 'calcul' }
B5Shape >> calculateCornerCoordinates [

	^ self mode calculateCornerCoordinates
]

{ #category : 'style' }
B5Shape >> colorMode [
	"p5js colorMode()"

	^ style colorMode
]

{ #category : 'style' }
B5Shape >> colorMode: aB5ColorMode [
	"p5js colorMode(mode)"

	style colorMode: aB5ColorMode
]

{ #category : 'background coloring' }
B5Shape >> fill [
	"p5js fill(): the current fill color"

	^ style fill
]

{ #category : 'background coloring' }
B5Shape >> fill: aColor [
	"p5js fill(color). aColor is a Color or a B5Color"

	style fill: aColor.
	self background: style fill
]

{ #category : 'initialization' }
B5Shape >> initialize [

	super initialize.
	style := B5Style new.
	self initializeTransformable.
	self mode: #center
]

{ #category : 'accessing' }
B5Shape >> mode [

	^ mode
]

{ #category : 'accessing' }
B5Shape >> mode: aSymbol [

	mode := (self modesDictionary at: aSymbol) new child: self
]

{ #category : 'accessing' }
B5Shape >> modesDictionary [

	^ ModesDictionary
]

{ #category : 'background coloring' }
B5Shape >> noFill [
	"p5js noFill()"

	style noFill.
	self background: style fill
]

{ #category : 'bordering' }
B5Shape >> noStroke [
	"p5js noStroke(). A later stroke: brings the stroke back"

	style noStroke.
	self rebuildBorder
]

{ #category : 'api - bounds' }
B5Shape >> position: aPoint [

	super position:( self mode calculateCornerCoordinatesFor: aPoint)
]

{ #category : 'private' }
B5Shape >> rebuildBorder [
	"Apply the stroke, weight and join of the style to the Bloc border. Open shapes redefine this to also apply their cap"

	| builder |
	builder := BlBorderBuilder new
		           paint: style stroke;
		           width: style strokeWeight;
		           yourself.
	style strokeJoin applyTo: builder.
	self border: builder build
]

{ #category : 'bordering' }
B5Shape >> stroke [
	"p5js stroke(): the current stroke color"

	^ style stroke
]

{ #category : 'bordering' }
B5Shape >> stroke: aColor [
	"p5js stroke(color). aColor is a Color or a B5Color"

	style stroke: aColor.
	self rebuildBorder
]

{ #category : 'bordering' }
B5Shape >> strokeJoin [
	"p5js strokeJoin(): a B5StrokeJoin"

	^ style strokeJoin
]

{ #category : 'bordering' }
B5Shape >> strokeJoin: aSymbolOrJoin [
	"p5js strokeJoin(join): a B5StrokeJoin, or #miter #round #bevel"

	style strokeJoin: aSymbolOrJoin.
	self rebuildBorder
]

{ #category : 'bordering' }
B5Shape >> strokeWeight [
	"p5js strokeWeight(): the stroke width"

	^ style strokeWeight
]

{ #category : 'bordering' }
B5Shape >> strokeWeight: aNumber [
	"p5js strokeWeight(n)"

	style strokeWeight: aNumber.
	self rebuildBorder
]

{ #category : 'accessing' }
B5Shape >> style [
	"The B5Style holding fill, stroke, weight, join and color mode"

	^ style
]
