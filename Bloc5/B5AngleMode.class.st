"
I am the abstract Strategy that says in which unit the angles given to a shape are expressed, a la p5js **angleMode()**.

Pattern: **Strategy**. Bloc works in degrees, so each mode converts the user's unit to degrees (toDegrees:) and back (fromDegrees:). B5Rotate, B5ShearX and B5ShearY are always built with degrees, so conversion happens once, when the command is created.

p5js mapping: DEGREES -> B5DegreesMode, RADIANS -> B5RadiansMode.
Deviation from p5js: the default is DEGREES (it was already the behaviour of B5Shape>>rotate:).

Usage:
```
B5Rect new angleMode: B5AngleMode radians; rotate: Float pi / 4.
```
"
Class {
	#name : 'B5AngleMode',
	#superclass : 'Object',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'instance creation' }
B5AngleMode class >> degrees [
	"p5js angleMode(DEGREES)"

	^ B5DegreesMode new
]

{ #category : 'instance creation' }
B5AngleMode class >> radians [
	"p5js angleMode(RADIANS)"

	^ B5RadiansMode new
]

{ #category : 'comparing' }
B5AngleMode >> = anObject [

	^ self class == anObject class
]

{ #category : 'converting' }
B5AngleMode >> fromDegrees: aNumber [
	"Answer aNumber (degrees) expressed in my unit"

	^ self subclassResponsibility
]

{ #category : 'comparing' }
B5AngleMode >> hash [

	^ self class hash
]

{ #category : 'converting' }
B5AngleMode >> toDegrees: aNumber [
	"Answer aNumber, expressed in my unit, as degrees"

	^ self subclassResponsibility
]
