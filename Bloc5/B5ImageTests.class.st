Class {
	#name : 'B5ImageTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5ImageTests >> testFromFile [

	| space img file |
	file := FileReference newTempFilePrefix: 'b5image' suffix: '.png'.
	file binaryWriteStreamDo: [ :stream |
		PNGReadWriter putForm: (Form extent: 20 @ 10 depth: 32) onStream: stream ].
	space := B5Space new.
	img := B5Image fromFilePath: file fullName.
	space root addChild: img.
	self assert: img sourceForm extent equals: 20 @ 10.
	file ensureDelete
]
