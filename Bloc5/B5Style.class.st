"
I hold the drawing state of a shape: fill, stroke color, stroke weight, stroke join, color mode, tint and text style (B5TextStyle).

Pattern: **Value object / Composite of attributes**. Instead of loose instance variables in every shape, the drawing state is one object that can be read, copied and compared. Every B5Shape owns one (B5Shape>>style). There is no push/pop in Bloc5: to scope a style, put shapes in a B5Group (or any parent element), each shape keeps its own B5Style.

p5js mapping: fill(), noFill(), stroke(), noStroke(), strokeWeight(), strokeJoin(), colorMode(), tint(), noTint(), and through textStyle the text*() functions.
I only store the state. The shape applies it to Bloc (see B5Shape>>rebuildBorder), so I do not know about Bloc.

Defaults: black fill, black stroke, stroke weight 0 (no border, like the shapes were before), miter join, RGB color mode.

Usage:
```
B5Style new stroke: Color red; strokeWeight: 4; strokeJoin: B5StrokeJoin round; yourself.
```
"
Class {
	#name : 'B5Style',
	#superclass : 'Object',
	#instVars : [
		'fill',
		'stroke',
		'strokeWeight',
		'strokeJoin',
		'colorMode',
		'textStyle',
		'tint'
	],
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'accessing' }
B5Style >> colorMode [
	"p5js colorMode(): the B5ColorMode used to build colors"

	^ colorMode
]

{ #category : 'accessing' }
B5Style >> colorMode: aB5ColorMode [

	colorMode := aB5ColorMode
]

{ #category : 'accessing' }
B5Style >> fill [
	"p5js fill(): the current fill, a Color"

	^ fill
]

{ #category : 'accessing' }
B5Style >> fill: aColor [

	fill := aColor asColor
]

{ #category : 'initialization' }
B5Style >> initialize [

	super initialize.
	fill := Color black.
	stroke := Color black.
	strokeWeight := 0.
	strokeJoin := B5StrokeJoin miter.
	colorMode := B5ColorMode rgb.
	textStyle := B5TextStyle new.
	tint := Color white
]

{ #category : 'accessing' }
B5Style >> noFill [
	"p5js noFill()"

	fill := Color transparent
]

{ #category : 'accessing' }
B5Style >> noStroke [
	"p5js noStroke(): a transparent stroke. A later stroke: brings the stroke back"

	stroke := Color transparent
]

{ #category : 'accessing' }
B5Style >> noTint [
	"p5js noTint(): white, which changes no color"

	tint := Color white
]

{ #category : 'accessing' }
B5Style >> stroke [
	"p5js stroke(): the current stroke color"

	^ stroke
]

{ #category : 'accessing' }
B5Style >> stroke: aColor [

	stroke := aColor asColor
]

{ #category : 'accessing' }
B5Style >> strokeJoin [
	"p5js strokeJoin(): a B5StrokeJoin"

	^ strokeJoin
]

{ #category : 'accessing' }
B5Style >> strokeJoin: aSymbolOrJoin [

	strokeJoin := aSymbolOrJoin asB5StrokeJoin
]

{ #category : 'accessing' }
B5Style >> strokeWeight [
	"p5js strokeWeight()"

	^ strokeWeight
]

{ #category : 'accessing' }
B5Style >> strokeWeight: aNumber [

	strokeWeight := aNumber
]

{ #category : 'accessing' }
B5Style >> textStyle [
	"p5js textFont(), textSize(), textAlign(), textLeading(), textWrap(): the B5TextStyle"

	^ textStyle
]

{ #category : 'accessing' }
B5Style >> textStyle: aB5TextStyle [

	textStyle := aB5TextStyle
]

{ #category : 'accessing' }
B5Style >> tint [
	"p5js tint(): the color an image is multiplied by. White when there is no tint"

	^ tint
]

{ #category : 'accessing' }
B5Style >> tint: aColor [

	tint := aColor asColor
]
