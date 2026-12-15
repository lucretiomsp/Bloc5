"
I am p5js image.mask(maskImage): a pixel keeps its color and its alpha is multiplied by the alpha of the pixel at the same place in the mask, so a transparent mask pixel hides it. The mask is scaled to the size of the Form that is filtered.

Pattern: **Decorator / Chain of Responsibility**: I am a B5ImageFilter like the others, so a mask can be chained with a blur or a tint. I own the mask Form, so I am the only filter that is built with another image.

Usage:
```
anImage filter: (B5MaskFilter mask: aMaskForm).
```
"
Class {
	#name : 'B5MaskFilter',
	#superclass : 'B5ImageFilter',
	#instVars : [
		'mask'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'instance creation' }
B5MaskFilter class >> mask: aForm [
	"p5js mask(maskImage): aForm is the mask"

	^ self new setMask: aForm
]

{ #category : 'applying' }
B5MaskFilter >> applyTo: aForm [

	| result scaledMask |
	result := aForm copy: aForm boundingBox.
	scaledMask := mask extent = aForm extent
		              ifTrue: [ mask ]
		              ifFalse: [ mask scaledToExactSize: aForm extent ].
	0 to: aForm height - 1 do: [ :y |
		0 to: aForm width - 1 do: [ :x |
			| color |
			color := aForm colorAt: x @ y.
			result colorAt: x @ y put: (color alpha: color alpha * (scaledMask colorAt: x @ y) alpha) ] ].
	^ result
]

{ #category : 'accessing' }
B5MaskFilter >> filterName [

	^ #mask
]

{ #category : 'accessing' }
B5MaskFilter >> mask [

	^ mask
]

{ #category : 'initialization' }
B5MaskFilter >> setMask: aForm [

	mask := aForm
]
