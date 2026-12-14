"
Tests of Phase 1 color: B5ColorMode (RGB, HSB, HSL), B5Color, B5Space color API.
"
Class {
	#name : 'B5ColorTests',
	#superclass : 'TestCase',
	#category : 'Bloc5-Tests',
	#package : 'Bloc5',
	#tag : 'Tests'
}

{ #category : 'tests' }
B5ColorTests >> testAlphaUsesModeMaximum [

	| color |
	color := B5ColorMode rgb colorFirst: 255 second: 0 third: 0 alpha: 51.
	self assert: color alpha closeTo: 51.
	self assert: color asColor alpha closeTo: 0.2
]

{ #category : 'tests' }
B5ColorTests >> testColorEquality [

	| a b |
	a := B5ColorMode rgb colorFirst: 10 second: 20 third: 30.
	b := B5ColorMode rgb colorFirst: 10 second: 20 third: 30.
	self assert: a equals: b.
	self assert: a hash equals: b hash.
	self deny: a = (B5ColorMode rgb colorFirst: 10 second: 20 third: 31)
]

{ #category : 'tests' }
B5ColorTests >> testCustomMaximum [

	| mode color |
	mode := B5RGBMode maximum: 1.
	color := mode colorFirst: 1 second: 0 third: 0.
	self assert: color asColor equals: Color red.
	self assert: color red closeTo: 1.
	self assert: ((mode colorFirst: 0.5 second: 0 third: 0) red - 0.5) abs < 0.01
]

{ #category : 'tests' }
B5ColorTests >> testGray [

	self assert: (B5ColorMode rgb colorGray: 255) asColor equals: Color white.
	self assert: (B5ColorMode hsb colorGray: 100) asColor equals: Color white.
	self assert: (B5ColorMode hsb colorGray: 0) asColor equals: Color black
]

{ #category : 'tests' }
B5ColorTests >> testHSBReadsHueSaturationBrightness [

	| color |
	color := B5ColorMode hsb colorFirst: 120 second: 100 third: 100.
	self assert: color asColor equals: Color green.
	self assert: color hue closeTo: 120.
	self assert: color saturation closeTo: 100.
	self assert: color brightness closeTo: 100
]

{ #category : 'tests' }
B5ColorTests >> testHSLLightness [

	| color |
	color := B5ColorMode hsl colorFirst: 0 second: 100 third: 50.
	self assert: color asColor equals: Color red.
	self assert: color lightness closeTo: 50.
	self assert: color saturation closeTo: 100
]

{ #category : 'tests' }
B5ColorTests >> testLerpEndsAndMiddle [

	| red blue middle |
	red := B5ColorMode rgb colorFirst: 255 second: 0 third: 0.
	blue := B5ColorMode rgb colorFirst: 0 second: 0 third: 255.
	self assert: (red lerp: blue amount: 0) asColor equals: Color red.
	self assert: (red lerp: blue amount: 1) asColor equals: Color blue.
	middle := red lerp: blue amount: 0.5.
	self assert: (middle red - 127.5) abs < 2.
	self assert: (middle blue - 127.5) abs < 2.
	self assert: middle mode equals: red mode
]

{ #category : 'tests' }
B5ColorTests >> testLerpAcceptsColorAndClamps [

	| red |
	red := B5ColorMode rgb colorFirst: 255 second: 0 third: 0.
	self assert: (red lerp: Color blue amount: 2) asColor equals: Color blue.
	self assert: (red lerp: Color blue amount: -1) asColor equals: Color red
]

{ #category : 'tests' }
B5ColorTests >> testMaximaMustHaveFourValues [

	self should: [ B5RGBMode maxima: #( 1 2 3 ) ] raise: Error
]

{ #category : 'tests' }
B5ColorTests >> testRGBReadsChannels [

	| color |
	color := B5ColorMode rgb colorFirst: 255 second: 0 third: 255.
	self assert: color red closeTo: 255.
	self assert: color green closeTo: 0.
	self assert: color blue closeTo: 255.
	self assert: color alpha closeTo: 255
]

{ #category : 'tests' }
B5ColorTests >> testSpaceColorMode [

	| space color |
	space := B5Space new.
	self assert: space colorMode equals: B5ColorMode rgb.
	space colorMode: B5ColorMode hsb.
	color := space colorFirst: 0 second: 100 third: 100.
	self assert: color asColor equals: Color red.
	self assert: color mode equals: B5ColorMode hsb
]

{ #category : 'tests' }
B5ColorTests >> testSpaceBackgroundAndClear [

	| space |
	space := B5Space new.
	space background: (B5ColorMode rgb colorFirst: 0 second: 0 third: 255).
	self assert: space root background paint color equals: Color blue.
	space addChild: B5Circle new.
	self assert: space root children size equals: 1.
	space clear.
	self assert: space root children isEmpty.
	self assert: space root background paint color equals: Color transparent
]
