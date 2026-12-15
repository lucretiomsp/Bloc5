"
Set of image examples (Phase 5). They build their pixels in code, so they need no file. Each one opens a B5Space.
"
Class {
	#name : 'B5ImageExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5ImageExamples >> exampleFilters [
	"p5js filter(): the same picture with each filter, and a chain"

	<script: 'self new exampleFilters'>
	| space |
	space := B5Space new.
	#( gray invert threshold posterize blur erode ) withIndexDo: [ :each :index |
		| image |
		image := self gradient.
		image filter: each.
		image at: (20 + (index - 1 \\ 3 * 190)) @ (20 + (index - 1 // 3 * 190)) size: 170 @ 170.
		space addChild: image ].
	space show
]

{ #category : 'examples' }
B5ImageExamples >> exampleMask [
	"p5js mask(): a circle of alpha shows the picture through a hole"

	<script: 'self new exampleMask'>
	| space image hole |
	space := B5Space new.
	space background: Color black.
	image := self gradient.
	hole := B5Image width: 64 height: 64.
	0 to: 63 do: [ :x |
		0 to: 63 do: [ :y |
			((x - 32) squared + (y - 32) squared) < 900 ifTrue: [ hole colorAt: x @ y put: Color black ] ] ].
	image mask: hole.
	image at: 100 @ 100 size: 300 @ 300.
	space addChild: image.
	space show
]

{ #category : 'examples' }
B5ImageExamples >> exampleModesAndTint [
	"p5js imageMode() and tint(): CORNER, CENTER and CORNERS, and a half transparent red"

	<script: 'self new exampleModesAndTint'>
	| space corner center corners |
	space := B5Space new.
	corner := self gradient.
	corner at: 50 @ 50 size: 150 @ 150.
	center := self gradient.
	center mode: #center; tint: (Color red alpha: 0.6); at: 400 @ 125 size: 150 @ 150.
	corners := self gradient.
	corners mode: #corners; at: 50 @ 300 size: 250 @ 450.
	space addChild: corner; addChild: center; addChild: corners.
	space show
]

{ #category : 'private' }
B5ImageExamples >> gradient [
	"A 64 by 64 image: red grows to the right, green grows down"

	| image |
	image := B5Image width: 64 height: 64.
	0 to: 63 do: [ :x |
		0 to: 63 do: [ :y |
			image colorAt: x @ y put: (Color r: x / 63 g: y / 63 b: 0.4) ] ].
	^ image
]
