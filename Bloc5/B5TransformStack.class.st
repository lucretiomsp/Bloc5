"
I keep the B5Transformation commands of a shape or group, in the order they were requested, and replay them on a Bloc transformation builder.

Pattern: **Command** invoker (history of commands). Transforms are composed in the order of the messages, not in a fixed translate-rotate-scale order, as in p5js. I am not a push/pop stack: Bloc5 has no push/pop, scoping is done with B5Group.

p5js mapping: resetMatrix() is reset; the other functions add a command.

Usage:
```
B5TransformStack new add: (B5Rotate degrees: 30); add: (B5Translate offset: 10 @ 0); yourself.
```
"
Class {
	#name : 'B5TransformStack',
	#superclass : 'Object',
	#instVars : [
		'commands'
	],
	#category : 'Bloc5-Transformations',
	#package : 'Bloc5',
	#tag : 'Transformations'
}

{ #category : 'adding' }
B5TransformStack >> add: aB5Transformation [
	"Append a command. The last added is applied last"

	^ commands add: aB5Transformation
]

{ #category : 'applying' }
B5TransformStack >> applyTo: aBlTransformationBuilder [
	"Replay every command, in order"

	commands do: [ :each | each applyTo: aBlTransformationBuilder ]
]

{ #category : 'accessing' }
B5TransformStack >> commands [

	^ commands
]

{ #category : 'initialization' }
B5TransformStack >> initialize [

	super initialize.
	commands := OrderedCollection new
]

{ #category : 'testing' }
B5TransformStack >> isEmpty [

	^ commands isEmpty
]

{ #category : 'removing' }
B5TransformStack >> reset [
	"p5js resetMatrix(): forget every command"

	commands := OrderedCollection new
]

{ #category : 'accessing' }
B5TransformStack >> size [

	^ commands size
]
