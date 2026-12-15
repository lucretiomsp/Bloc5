"
I create a shape from the name of its kind, so code that only knows a name (a file, a menu, a test) does not need the class.

Pattern: **Simple Factory**. I find the class among the concrete subclasses of B5Shape by their kindName (B5RegularPolygon answers #regularPolygon), so a new shape is available as soon as it exists and nothing here lists the shapes.

Usage:
```
B5ShapeFactory named: #star.
B5ShapeFactory kinds.
```
"
Class {
	#name : 'B5ShapeFactory',
	#superclass : 'Object',
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
B5ShapeFactory class >> classNamed: aSymbol [
	"The concrete shape class of the kind aSymbol"

	^ self shapeClasses
		  detect: [ :each | each kindName == aSymbol ]
		  ifNone: [ self error: 'Unknown shape kind: ' , aSymbol printString ]
]

{ #category : 'accessing' }
B5ShapeFactory class >> kinds [
	"The names of the kinds of shape I can create"

	^ (self shapeClasses collect: #kindName) asSortedCollection asArray
]

{ #category : 'instance creation' }
B5ShapeFactory class >> named: aSymbol [
	"A new shape of the kind aSymbol, with its default size and style"

	^ (self classNamed: aSymbol) new
]

{ #category : 'accessing' }
B5ShapeFactory class >> shapeClasses [

	^ B5Shape allSubclasses reject: #isAbstractShape
]
