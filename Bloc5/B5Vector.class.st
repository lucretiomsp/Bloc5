"
I am a vector of three numbers, a la **p5.Vector** (createVector).

Pattern: **Value object**. I am immutable: every operation answers a new vector and leaves the receiver alone. This is the deviation from p5.Vector, where add(), mult()... change the receiver (p5.Vector.add(a, b) is the same as my add:). Two vectors with the same components are equal.

Angles are in radians (p5.Vector does the same unless angleMode is DEGREES). headingIn: and rotate:in: take a B5AngleMode when you want degrees.

p5.Vector mapping:
  set, copy                 -> x:y:z: and copy (a value is its own copy)
  add, sub, mult, div, rem  -> add:, sub:, mult:, div:, rem:
  mag, magSq                -> mag, magSq
  dot, cross, dist          -> dot:, cross:, dist:
  normalize, limit, setMag  -> normalize, limit:, setMag:
  heading, setHeading       -> heading, setHeading:
  rotate, angleBetween      -> rotate:, angleBetween:
  lerp, slerp, reflect      -> lerp:amount:, slerp:amount:, reflect:
  array, equals, toString   -> array, =, printString
  clampToZero               -> clampToZero
  fromAngle, fromAngles     -> B5Vector class>>fromAngle:, fromAngles:phi:
  random2D, random3D        -> B5Vector class>>random2DUsing:, random3DUsing: (they take the B5RandomSource)

Usage:
```
| v |
v := B5Vector x: 3 y: 4.
v mag.                          ""5.0""
(v add: (B5Vector x: 1 y: 1)) array.   ""#(4 5 0)""
v normalize.
```
"
Class {
	#name : 'B5Vector',
	#superclass : 'Object',
	#instVars : [
		'x',
		'y',
		'z'
	],
	#category : 'Bloc5-Math',
	#package : 'Bloc5',
	#tag : 'Math'
}

{ #category : 'instance creation' }
B5Vector class >> fromAngle: anAngle [
	"p5.Vector.fromAngle(angle): the unit vector of anAngle (radians)"

	^ self fromAngle: anAngle length: 1
]

{ #category : 'instance creation' }
B5Vector class >> fromAngle: anAngle length: aNumber [
	"A vector of length aNumber pointing at anAngle (radians) in the xy plane"

	^ self x: anAngle cos * aNumber y: anAngle sin * aNumber
]

{ #category : 'instance creation' }
B5Vector class >> fromAngles: theta phi: phi [
	"p5.Vector.fromAngles(theta, phi): a unit vector from two angles (radians)"

	^ self fromAngles: theta phi: phi length: 1
]

{ #category : 'instance creation' }
B5Vector class >> fromAngles: theta phi: phi length: aNumber [

	^ self
		  x: aNumber * theta sin * phi sin
		  y: aNumber * theta cos negated
		  z: aNumber * theta sin * phi cos
]

{ #category : 'instance creation' }
B5Vector class >> random2DUsing: aB5UniformRandom [
	"p5.Vector.random2D(): a unit vector with a random direction in the xy plane"

	^ self fromAngle: aB5UniformRandom next * Float twoPi
]

{ #category : 'instance creation' }
B5Vector class >> random3DUsing: aB5UniformRandom [
	"p5.Vector.random3D(): a unit vector with a random direction in space"

	| angle height radius |
	angle := aB5UniformRandom next * Float twoPi.
	height := aB5UniformRandom next * 2 - 1.
	radius := (1 - (height * height)) sqrt.
	^ self x: radius * angle cos y: radius * angle sin z: height
]

{ #category : 'instance creation' }
B5Vector class >> x: xNumber y: yNumber [
	"p5js createVector(x, y)"

	^ self x: xNumber y: yNumber z: 0
]

{ #category : 'instance creation' }
B5Vector class >> x: xNumber y: yNumber z: zNumber [
	"p5js createVector(x, y, z)"

	^ self basicNew
		  setX: xNumber y: yNumber z: zNumber;
		  yourself
]

{ #category : 'instance creation' }
B5Vector class >> zero [

	^ self x: 0 y: 0 z: 0
]

{ #category : 'comparing' }
B5Vector >> = anObject [

	^ self class == anObject class and: [
		  x = anObject x and: [ y = anObject y and: [ z = anObject z ] ] ]
]

{ #category : 'arithmetic' }
B5Vector >> add: aB5Vector [
	"p5.Vector add(v)"

	^ self class x: x + aB5Vector x y: y + aB5Vector y z: z + aB5Vector z
]

{ #category : 'geometry' }
B5Vector >> angleBetween: aB5Vector [
	"p5.Vector angleBetween(v): the signed angle in radians between the receiver and aB5Vector, 0 if one of them is the zero vector.
	 The sign is the sign of z in the cross product (positive from x towards y)"

	| lengths cosine angle |
	lengths := self mag * aB5Vector mag.
	lengths = 0 ifTrue: [ ^ 0 ].
	cosine := ((self dot: aB5Vector) / lengths min: 1) max: -1.
	angle := cosine arcCos.
	^ (self cross: aB5Vector) z < 0
		  ifTrue: [ angle negated ]
		  ifFalse: [ angle ]
]

{ #category : 'converting' }
B5Vector >> array [
	"p5.Vector array()"

	^ { x. y. z }
]

{ #category : 'converting' }
B5Vector >> asPoint [
	"The xy part, as a Point"

	^ x @ y
]

{ #category : 'arithmetic' }
B5Vector >> clampToZero [
	"p5.Vector clampToZero(): the components that are 0 but for rounding errors become exactly 0"

	^ self class
		  x: (self zeroIfTiny: x)
		  y: (self zeroIfTiny: y)
		  z: (self zeroIfTiny: z)
]

{ #category : 'comparing' }
B5Vector >> closeTo: aB5Vector [
	"Equal but for rounding errors"

	^ (x closeTo: aB5Vector x) and: [
		  (y closeTo: aB5Vector y) and: [ z closeTo: aB5Vector z ] ]
]

{ #category : 'comparing' }
B5Vector >> closeTo: aB5Vector precision: aNumber [
	"Each component is within aNumber of the other (TestCase>>assert:closeTo: uses this)"

	^ (x closeTo: aB5Vector x precision: aNumber) and: [
		  (y closeTo: aB5Vector y precision: aNumber) and: [
			  z closeTo: aB5Vector z precision: aNumber ] ]
]

{ #category : 'copying' }
B5Vector >> copy [
	"p5.Vector copy(): I am a Value object, I am my own copy"

	^ self
]

{ #category : 'geometry' }
B5Vector >> cross: aB5Vector [
	"p5.Vector cross(v)"

	^ self class
		  x: y * aB5Vector z - (z * aB5Vector y)
		  y: z * aB5Vector x - (x * aB5Vector z)
		  z: x * aB5Vector y - (y * aB5Vector x)
]

{ #category : 'geometry' }
B5Vector >> dist: aB5Vector [
	"p5.Vector dist(v): the distance between the points the two vectors point to"

	^ (self sub: aB5Vector) mag
]

{ #category : 'arithmetic' }
B5Vector >> div: aNumber [
	"p5.Vector div(n)"

	aNumber = 0 ifTrue: [ ^ ZeroDivide new signal ].
	^ self class x: x / aNumber y: y / aNumber z: z / aNumber
]

{ #category : 'geometry' }
B5Vector >> dot: aB5Vector [
	"p5.Vector dot(v)"

	^ x * aB5Vector x + (y * aB5Vector y) + (z * aB5Vector z)
]

{ #category : 'geometry' }
B5Vector >> heading [
	"p5.Vector heading(): the angle of the xy part, in radians"

	^ y arcTan: x
]

{ #category : 'geometry' }
B5Vector >> headingIn: aB5AngleMode [
	"heading, in the unit of aB5AngleMode"

	^ aB5AngleMode fromDegrees: self heading radiansToDegrees
]

{ #category : 'comparing' }
B5Vector >> hash [

	^ x hash bitXor: (y hash bitXor: z hash)
]

{ #category : 'geometry' }
B5Vector >> lerp: aB5Vector amount: aNumber [
	"p5.Vector lerp(v, amt)"

	^ self class
		  x: (x lerpTo: aB5Vector x amount: aNumber)
		  y: (y lerpTo: aB5Vector y amount: aNumber)
		  z: (z lerpTo: aB5Vector z amount: aNumber)
]

{ #category : 'geometry' }
B5Vector >> limit: aNumber [
	"p5.Vector limit(max): the receiver, shortened to aNumber if it is longer"

	^ self magSq > (aNumber * aNumber)
		  ifTrue: [ self setMag: aNumber ]
		  ifFalse: [ self ]
]

{ #category : 'geometry' }
B5Vector >> mag [
	"p5.Vector mag(): the length"

	^ self magSq sqrt
]

{ #category : 'geometry' }
B5Vector >> magSq [
	"p5.Vector magSq(): the length squared"

	^ self dot: self
]

{ #category : 'arithmetic' }
B5Vector >> mult: aNumber [
	"p5.Vector mult(n)"

	^ self class x: x * aNumber y: y * aNumber z: z * aNumber
]

{ #category : 'geometry' }
B5Vector >> normalize [
	"p5.Vector normalize(): length 1, same direction. The zero vector stays the zero vector"

	| length |
	length := self mag.
	^ length = 0
		  ifTrue: [ self ]
		  ifFalse: [ self div: length ]
]

{ #category : 'printing' }
B5Vector >> printOn: aStream [
	"p5.Vector toString()"

	aStream
		nextPutAll: 'B5Vector(';
		print: x;
		nextPutAll: ', ';
		print: y;
		nextPutAll: ', ';
		print: z;
		nextPut: $)
]

{ #category : 'geometry' }
B5Vector >> reflect: aB5Vector [
	"p5.Vector reflect(surfaceNormal): the receiver bounced off a surface whose normal is aB5Vector"

	| normal |
	normal := aB5Vector normalize.
	^ self sub: (normal mult: 2 * (self dot: normal))
]

{ #category : 'arithmetic' }
B5Vector >> rem: aB5Vector [
	"p5.Vector rem(v): the remainder of each component"

	^ self class
		  x: x \\ aB5Vector x
		  y: y \\ aB5Vector y
		  z: z \\ aB5Vector z
]

{ #category : 'geometry' }
B5Vector >> rotate: anAngle [
	"p5.Vector rotate(angle): the xy part turned by anAngle (radians), z unchanged"

	| cosine sine |
	cosine := anAngle cos.
	sine := anAngle sin.
	^ self class
		  x: x * cosine - (y * sine)
		  y: x * sine + (y * cosine)
		  z: z
]

{ #category : 'geometry' }
B5Vector >> rotate: anAngle in: aB5AngleMode [
	"rotate:, with anAngle in the unit of aB5AngleMode"

	^ self rotate: (aB5AngleMode toDegrees: anAngle) degreesToRadians
]

{ #category : 'geometry' }
B5Vector >> setHeading: anAngle [
	"p5.Vector setHeading(angle): same length in the xy plane, new direction (radians)"

	| length |
	length := (x * x + (y * y)) sqrt.
	^ self class x: anAngle cos * length y: anAngle sin * length z: z
]

{ #category : 'geometry' }
B5Vector >> setMag: aNumber [
	"p5.Vector setMag(len): same direction, length aNumber"

	^ self normalize mult: aNumber
]

{ #category : 'initialization' }
B5Vector >> setX: xNumber y: yNumber z: zNumber [

	x := xNumber.
	y := yNumber.
	z := zNumber
]

{ #category : 'geometry' }
B5Vector >> slerp: aB5Vector amount: aNumber [
	"p5.Vector slerp(v, amt): turn along the arc to aB5Vector while the length goes from mine to its.
	 When the directions are the same or opposite the arc is undefined and I answer lerp:amount:"

	| from to angle sine length |
	(self magSq = 0 or: [ aB5Vector magSq = 0 ]) ifTrue: [
		^ self lerp: aB5Vector amount: aNumber ].
	from := self normalize.
	to := aB5Vector normalize.
	angle := ((from dot: to) min: 1) max: -1.
	angle := angle arcCos.
	sine := angle sin.
	sine abs < 1.0e-9 ifTrue: [ ^ self lerp: aB5Vector amount: aNumber ].
	length := self mag lerpTo: aB5Vector mag amount: aNumber.
	^ ((from mult: ((1 - aNumber) * angle) sin) add: (to mult: (aNumber * angle) sin))
		  div: sine / length
]

{ #category : 'arithmetic' }
B5Vector >> sub: aB5Vector [
	"p5.Vector sub(v)"

	^ self class x: x - aB5Vector x y: y - aB5Vector y z: z - aB5Vector z
]

{ #category : 'accessing' }
B5Vector >> x [

	^ x
]

{ #category : 'accessing' }
B5Vector >> y [

	^ y
]

{ #category : 'accessing' }
B5Vector >> z [

	^ z
]

{ #category : 'private' }
B5Vector >> zeroIfTiny: aNumber [

	^ aNumber abs < 1.0e-12
		  ifTrue: [ 0 ]
		  ifFalse: [ aNumber ]
]
