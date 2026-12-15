"
I am p5js tint(color): every channel of a pixel is multiplied by the same channel of my color, so white changes nothing and a gray darkens. The alpha of the color fades the image. Pattern: Template Method (concrete B5PixelFilter).

Usage:
```
(B5ImageFilter tint: (Color red alpha: 0.5)) applyTo: aForm.
```
"
Class {
	#name : 'B5TintFilter',
	#superclass : 'B5PixelFilter',
	#instVars : [
		'color'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'instance creation' }
B5TintFilter class >> color: aColor [

	^ self new setColor: aColor asColor
]

{ #category : 'accessing' }
B5TintFilter >> color [

	^ color
]

{ #category : 'applying' }
B5TintFilter >> colorFor: aColor [

	^ Color
		  r: aColor red * color red
		  g: aColor green * color green
		  b: aColor blue * color blue
		  alpha: aColor alpha * color alpha
]

{ #category : 'accessing' }
B5TintFilter >> filterName [

	^ #tint
]

{ #category : 'initialization' }
B5TintFilter >> initialize [

	super initialize.
	color := Color white
]

{ #category : 'initialization' }
B5TintFilter >> setColor: aColor [

	color := aColor
]
