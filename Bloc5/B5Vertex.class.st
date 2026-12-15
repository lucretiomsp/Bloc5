"
I am the abstract superclass of the vertices a B5ShapeBuilder collects between beginShape and endShape, a la p5js **vertex()**, **bezierVertex()** and **splineVertex()**.

Pattern: **Visitor** (the element side). A vertex does not know how it becomes points on the path: it only dispatches to the visitor with acceptVisitor:. B5PathSampler is the visitor that turns a list of vertices into points. A new kind of vertex is a new subclass plus one new method on the visitor.

My subclasses are values: they are equal when their coordinates are equal.
"
Class {
	#name : 'B5Vertex',
	#superclass : 'Object',
	#category : 'Bloc5-CustomShapes',
	#package : 'Bloc5',
	#tag : 'CustomShapes'
}

{ #category : 'visiting' }
B5Vertex >> acceptVisitor: aVisitor [
	"Double dispatch: send the visitor the message that fits my kind"

	^ self subclassResponsibility
]
