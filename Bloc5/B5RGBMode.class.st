"
Red, green, blue and alpha color space (p5js colorMode(RGB)). Pattern: Strategy (concrete strategy of B5ColorMode).
Default maxima: 255 for the four channels, as in p5js.
"
Class {
	#name : 'B5RGBMode',
	#superclass : 'B5ColorMode',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'maxima' }
B5RGBMode >> blueMaximum [

	^ maxima third
]

{ #category : 'maxima' }
B5RGBMode >> defaultMaxima [

	^ #( 255 255 255 255 )
]

{ #category : 'maxima' }
B5RGBMode >> greenMaximum [

	^ maxima second
]

{ #category : 'creating colors' }
B5RGBMode >> rawColorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [

	^ Color
		  r: aNumber / self redMaximum asFloat
		  g: bNumber / self greenMaximum asFloat
		  b: cNumber / self blueMaximum asFloat
		  alpha: dNumber / self alphaMaximum asFloat
]

{ #category : 'creating colors' }
B5RGBMode >> rawColorGray: aNumber alpha: bNumber [

	^ self rawColorFirst: aNumber second: aNumber third: aNumber alpha: bNumber
]

{ #category : 'maxima' }
B5RGBMode >> redMaximum [

	^ maxima first
]
