"
Set of text examples (Phase 5). Each one opens a B5Space.
"
Class {
	#name : 'B5TextExamples',
	#superclass : 'Object',
	#category : 'Bloc5-Examples',
	#package : 'Bloc5',
	#tag : 'Examples'
}

{ #category : 'examples' }
B5TextExamples >> exampleAlignment [
	"p5js textAlign(): the same anchor point (the cross) with the three horizontal alignments"

	<script: 'self new exampleAlignment'>
	| space |
	space := B5Space new.
	space addChild: (B5Rect new fill: Color lightGray; at: 300 @ 300 size: 2 @ 600; yourself).
	#( left center right ) withIndexDo: [ :each :index |
		space addChild: ((B5Text string: each asString at: 300 @ (index * 100))
				 textSize: 32;
				 textAlign: each;
				 fill: Color blue;
				 yourself) ].
	space show
]

{ #category : 'examples' }
B5TextExamples >> exampleBox [
	"p5js text(str, x, y, w, h): the text wraps in a box, word by word, and char by char"

	<script: 'self new exampleBox'>
	| space word char |
	space := B5Space new.
	word := B5Text new text: 'The quick brown fox jumps over the lazy dog'; textSize: 24; at: 20 @ 20 size: 200 @ 300; yourself.
	char := B5Text new text: 'The quick brown fox jumps over the lazy dog'; textSize: 24; textWrap: #char; at: 320 @ 20 size: 200 @ 300; yourself.
	space addChild: word; addChild: char.
	space show
]

{ #category : 'examples' }
B5TextExamples >> exampleHola [

	<script: 'self new exampleHola'>
	| space tx |
	space := B5Space new.
	tx := B5Text new
		      text: 'Hola Ameeeeeeeeega';
		      fontSize: 49;
		      fill: Color red.

	space addChild: tx.

	space show
]

{ #category : 'examples' }
B5TextExamples >> exampleStyles [
	"p5js textStyle() and textLeading(): four emphases and a wide leading"

	<script: 'self new exampleStyles'>
	| space text |
	space := B5Space new.
	text := B5Text string: 'normal' , String lf , 'italic' , String lf , 'bold' , String lf , 'boldItalic' at: 40 @ 40.
	text textSize: 40; textLeading: 70.
	space addChild: text.
	#( italic bold boldItalic ) withIndexDo: [ :each :index |
		space addChild: ((B5Text string: each asString at: 300 @ (40 + (index * 70)))
				 textSize: 40;
				 textStyle: each;
				 fill: Color orange;
				 yourself) ].
	space show
]
