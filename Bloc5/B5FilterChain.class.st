"
I am a filter made of filters that are applied one after the other.

Pattern: **Chain of Responsibility / Composite**: I am a B5ImageFilter, so a chain can hold chains and can be used where one filter is. I am immutable: `,` answers a new chain.

Usage:
```
B5ImageFilter gray , B5ImageFilter invert , (B5ImageFilter blur: 2).
```
"
Class {
	#name : 'B5FilterChain',
	#superclass : 'B5ImageFilter',
	#instVars : [
		'filters'
	],
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'instance creation' }
B5FilterChain class >> with: aFilter with: anotherFilter [
	"A chain that applies aFilter and then anotherFilter"

	^ self new setFilters: aFilter filters , anotherFilter filters
]

{ #category : 'applying' }
B5FilterChain >> applyTo: aForm [

	^ filters inject: aForm into: [ :form :each | each applyTo: form ]
]

{ #category : 'accessing' }
B5FilterChain >> filters [

	^ filters
]

{ #category : 'initialization' }
B5FilterChain >> setFilters: aCollection [

	filters := aCollection asArray
]
