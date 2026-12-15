"
I am the filter that changes nothing. Pattern: **Null Object**, so a B5Image that has no tint asks a filter anyway and never tests for none.
"
Class {
	#name : 'B5NoFilter',
	#superclass : 'B5ImageFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5NoFilter >> applyTo: aForm [

	^ aForm
]
