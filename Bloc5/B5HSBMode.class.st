"
Hue, saturation, brightness and alpha color space (p5js colorMode(HSB)). Pattern: Strategy (concrete strategy of B5ColorMode).
Default maxima: 360, 100, 100 and 1, as in p5js.
"
Class {
	#name : 'B5HSBMode',
	#superclass : 'B5ColorMode',
	#category : 'Bloc5-Style',
	#package : 'Bloc5',
	#tag : 'Style'
}

{ #category : 'maxima' }
B5HSBMode >> brightnessMaximum [

	^ maxima third
]

{ #category : 'maxima' }
B5HSBMode >> defaultMaxima [

	^ #( 360 100 100 1 )
]

{ #category : 'maxima' }
B5HSBMode >> hueMaximum [

	^ maxima first
]

{ #category : 'creating colors' }
B5HSBMode >> rawColorFirst: aNumber second: bNumber third: cNumber alpha: dNumber [

	^ Color
		  h: aNumber / self hueMaximum asFloat * 360
		  s: bNumber / self saturationMaximum asFloat
		  v: cNumber / self brightnessMaximum asFloat
		  alpha: dNumber / self alphaMaximum asFloat
]

{ #category : 'creating colors' }
B5HSBMode >> rawColorGray: aNumber alpha: bNumber [

	^ self rawColorFirst: 0 second: 0 third: aNumber alpha: bNumber
]

{ #category : 'maxima' }
B5HSBMode >> saturationMaximum [

	^ maxima second
]
