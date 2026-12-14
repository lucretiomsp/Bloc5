"
I group shapes under one parent element, so they can be transformed together and so a style or transform is scoped to them. I replace p5js **push()** and **pop()**, which Bloc5 does not have by design.

Pattern: **Composite**. I am a Bloc element and my children are shapes or other groups, so groups nest. A child inherits the transform of its parent and keeps its own B5Style. To draw a few shapes rotated and leave the others alone, put the few in a group and rotate the group, instead of pushing and popping a global state.

p5js mapping: push() ... translate/rotate/scale ... pop() -> a B5Group with the shapes, then translate: rotate: scale: on the group.

I am transparent and as big as a B5Space. As in p5js the transforms turn around the top-left corner (0@0 of the space).

Usage:
```
| space group |
space := B5Space new.
group := B5Group with: { B5Circle new diameter: 40; fill: Color red. B5Rect new fill: Color blue }.
group rotate: 15.
space addChild: group.
space show.
```
"
Class {
	#name : 'B5Group',
	#superclass : 'BlElement',
	#traits : 'B5EventHandler + B5Transformable',
	#classTraits : 'B5EventHandler classTrait + B5Transformable classTrait',
	#category : 'Bloc5-Shapes',
	#package : 'Bloc5',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
B5Group class >> with: aCollectionOfShapes [
	"Answer a group of aCollectionOfShapes"

	^ self new addAll: aCollectionOfShapes; yourself
]

{ #category : 'adding' }
B5Group >> add: aShape [
	"Add a shape or another group to me"

	^ self addChild: aShape
]

{ #category : 'adding' }
B5Group >> addAll: aCollectionOfShapes [

	self addChildren: aCollectionOfShapes
]

{ #category : 'initialization' }
B5Group >> initialize [

	super initialize.
	self initializeTransformable.
	self
		background: Color transparent;
		extent: B5Space extent;
		clipChildren: false
]

{ #category : 'accessing' }
B5Group >> shapes [
	"The shapes and groups I hold"

	^ self children asArray
]
