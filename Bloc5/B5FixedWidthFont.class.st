"
Test double of B5Font: every character is 10 wide, the ascent is 8 and the descent is 2, so the tests of the wrap, the alignment and the layout do not depend on the fonts of the machine.
"
Class {
	#name : 'B5FixedWidthFont',
	#superclass : 'B5Font',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'metrics' }
B5FixedWidthFont >> ascent [

	^ 8
]

{ #category : 'metrics' }
B5FixedWidthFont >> descent [

	^ 2
]

{ #category : 'metrics' }
B5FixedWidthFont >> widthOf: aString [

	^ aString size * 10
]
