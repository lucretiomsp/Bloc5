"
I am the abstract filter that gives each pixel a new color computed from its own color.

Pattern: **Template Method**. applyTo: fixes the steps (copy the Form, visit every pixel, store the new color) and the subclasses redefine the one hook colorFor:.
"
Class {
	#name : 'B5PixelFilter',
	#superclass : 'B5ImageFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5PixelFilter >> applyTo: aForm [

	| result |
	result := aForm copy: aForm boundingBox.
	0 to: aForm height - 1 do: [ :y |
		0 to: aForm width - 1 do: [ :x |
			result colorAt: x @ y put: (self colorFor: (aForm colorAt: x @ y)) ] ].
	^ result
]

{ #category : 'applying' }
B5PixelFilter >> colorFor: aColor [
	"Hook: the color that replaces aColor"

	^ self subclassResponsibility
]

{ #category : 'private' }
B5PixelFilter >> grayOf: aColor [
	"The brightness of aColor as the eye sees it, from 0 to 1"

	^ (aColor red * 0.299) + (aColor green * 0.587) + (aColor blue * 0.114)
]
