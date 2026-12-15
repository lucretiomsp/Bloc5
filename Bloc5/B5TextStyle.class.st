"
I hold the typographic state of a text: its font, its alignment on both axes, its leading and its wrap. Every B5Style owns one (B5Style>>textStyle), and so every shape and B5Space.

Pattern: **Value object / Composite of attributes**, like B5Style. The font is itself a value (B5Font) and the alignments and the wrap are Strategies, so I only join them. I do not know about Bloc, but for B5Font (which measures through Bloc).

p5js mapping:
- textFont(), textSize(), textStyle() -> font, size:, emphasis:
- textAlign(h, v) -> horizontalAlign:, verticalAlign:, align:vertical:
- textLeading() -> leading:
- textWrap() -> wrap:

As p5js does, setting the size also sets the leading to 1.25 times the size (the ratio of defaultLeadingRatio); a later leading: wins.

Defaults: Helvetica, 16, normal, left and top (the top left anchor B5Text always had; p5js is left and baseline), leading 20, word wrap.

Usage:
```
B5TextStyle new size: 24; emphasis: #bold; align: #center vertical: #center; yourself.
```
"
Class {
	#name : 'B5TextStyle',
	#superclass : 'Object',
	#instVars : [
		'font',
		'horizontalAlign',
		'verticalAlign',
		'leading',
		'wrap'
	],
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5TextStyle class >> defaultLeadingRatio [
	"The leading of p5js is 1.25 times the text size"

	^ 5 / 4
]

{ #category : 'accessing' }
B5TextStyle >> align: aHorizontalSymbolOrAlign vertical: aVerticalSymbolOrAlign [
	"p5js textAlign(horizAlign, vertAlign)"

	self horizontalAlign: aHorizontalSymbolOrAlign.
	self verticalAlign: aVerticalSymbolOrAlign
]

{ #category : 'accessing' }
B5TextStyle >> emphasis [
	"p5js textStyle(): a B5FontEmphasis"

	^ font emphasis
]

{ #category : 'accessing' }
B5TextStyle >> emphasis: aSymbolOrEmphasis [
	"p5js textStyle(s): #normal #italic #bold #boldItalic or a B5FontEmphasis"

	font := font withEmphasis: aSymbolOrEmphasis asB5FontEmphasis
]

{ #category : 'accessing' }
B5TextStyle >> family: aString [
	"p5js textFont(name)"

	font := font withFamily: aString
]

{ #category : 'accessing' }
B5TextStyle >> font [
	"p5js textFont(): the B5Font"

	^ font
]

{ #category : 'accessing' }
B5TextStyle >> font: aStringOrFont [
	"p5js textFont(font): a B5Font, or a family name that keeps the size and the emphasis. The leading is not changed"

	font := aStringOrFont asB5FontIn: font
]

{ #category : 'accessing' }
B5TextStyle >> horizontalAlign [
	"p5js textAlign(): the B5HorizontalAlign"

	^ horizontalAlign
]

{ #category : 'accessing' }
B5TextStyle >> horizontalAlign: aSymbolOrAlign [
	"p5js textAlign(horizAlign): #left #center #right or a B5HorizontalAlign"

	horizontalAlign := aSymbolOrAlign asB5HorizontalAlign
]

{ #category : 'initialization' }
B5TextStyle >> initialize [

	super initialize.
	font := B5Font new.
	horizontalAlign := B5HorizontalAlign left.
	verticalAlign := B5VerticalAlign top.
	wrap := B5TextWrap word.
	leading := font size * self class defaultLeadingRatio
]

{ #category : 'accessing' }
B5TextStyle >> leading [
	"p5js textLeading(): the distance from a baseline to the next one"

	^ leading
]

{ #category : 'accessing' }
B5TextStyle >> leading: aNumber [
	"p5js textLeading(n)"

	leading := aNumber
]

{ #category : 'accessing' }
B5TextStyle >> size [
	"p5js textSize()"

	^ font size
]

{ #category : 'accessing' }
B5TextStyle >> size: aNumber [
	"p5js textSize(n). Also sets the leading, as p5js does"

	font := font withSize: aNumber.
	leading := aNumber * self class defaultLeadingRatio
]

{ #category : 'accessing' }
B5TextStyle >> verticalAlign [
	"p5js textAlign(): the B5VerticalAlign"

	^ verticalAlign
]

{ #category : 'accessing' }
B5TextStyle >> verticalAlign: aSymbolOrAlign [
	"p5js textAlign(horizAlign, vertAlign): #top #center #bottom #baseline or a B5VerticalAlign"

	verticalAlign := aSymbolOrAlign asB5VerticalAlign
]

{ #category : 'accessing' }
B5TextStyle >> widthOf: aString [
	"p5js textWidth(str), in my font"

	^ font widthOf: aString
]

{ #category : 'accessing' }
B5TextStyle >> wrap [
	"p5js textWrap(): the B5TextWrap"

	^ wrap
]

{ #category : 'accessing' }
B5TextStyle >> wrap: aSymbolOrWrap [
	"p5js textWrap(style): #word #char or a B5TextWrap"

	wrap := aSymbolOrWrap asB5TextWrap
]
