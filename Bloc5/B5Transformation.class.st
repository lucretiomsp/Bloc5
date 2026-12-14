"
I am the abstract Command of a 2D transformation, a la p5js **translate()**, **rotate()**, **scale()**, **shearX()**, **shearY()** and **applyMatrix()**.

Pattern: **Command**. A transformation is an object that knows how to apply itself to a Bloc transformation builder (applyTo:). A B5TransformStack keeps the commands of a shape in order and replays them, which replaces the blocks the shapes used to store. Because commands are objects they can be listed, compared, counted and tested.

Subclasses: B5Translate, B5Rotate, B5Scale, B5ShearX, B5ShearY, B5ApplyMatrix. Angles are always stored in degrees (see B5AngleMode).
"
Class {
	#name : 'B5Transformation',
	#superclass : 'Object',
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'applying' }
B5Transformation >> applyTo: aBlTransformationBuilder [
	"Add my transformation to aBlTransformationBuilder"

	self subclassResponsibility
]
