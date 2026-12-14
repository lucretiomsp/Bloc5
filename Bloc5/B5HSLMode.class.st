"
Hue, saturation, lightness and alpha color space (p5js colorMode(HSL)). Pattern: Strategy (concrete strategy of B5ColorMode).
Default maxima: 360, 100, 100 and 1, as in p5js. Its saturation is the HSL one.
"
Class {
	#name : 'B5HSLMode',
	#superclass : 'B5ColorMode',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'maxima' }
B5HSLMode >> defaultMaxima [

	^ #( 360 100 100 1 )
]

{ #category : 'maxima' }
B5HSLMode >> hueMaximum [

	^ maxima first
]

{ #category : 'maxima' }
B5HSLMode >> lightnessMaximum [

	^ maxima third
]

{ #category : 'creating colors' }
B5HSLMode >> rawColorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [

	^ Color
		  h: aNumber / self hueMaximum asFloat * 360
		  s: bNumber / self saturationMaximum asFloat
		  l: cNumber / self lightnessMaximum asFloat
		  alpha: dNumber / self alphaMaximum asFloat
]

{ #category : 'creating colors' }
B5HSLMode >> rawColorGray: aNumber alpha: bNumber [

	^ self rawColorFirst: 0 second: 0 third: aNumber alpha: bNumber
]

{ #category : 'maxima' }
B5HSLMode >> saturationMaximum [

	^ maxima second
]

{ #category : 'reading channels' }
B5HSLMode >> saturationOf: aColor [

	^ aColor hslSaturation * self saturationMaximum
]
