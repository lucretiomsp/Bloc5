"
Test double that records the messages a B5Transformation sends to a Bloc transformation builder, so commands can be tested without a Bloc element.
"
Class {
	#name : 'B5RecordingBuilder',
	#superclass : 'Object',
	#instVars : [
		'log'
	],
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'instance creation' }
B5RecordingBuilder class >> on: aCollection [

	^ self new setLog: aCollection
]

{ #category : 'recording' }
B5RecordingBuilder >> rotateBy: aNumber [

	log add: #rotateBy: -> aNumber
]

{ #category : 'initialization' }
B5RecordingBuilder >> setLog: aCollection [

	log := aCollection
]

{ #category : 'recording' }
B5RecordingBuilder >> translateBy: aPoint [

	log add: #translateBy: -> aPoint
]
