"
I am p5js filter(DILATE): every pixel becomes the lightest of its neighbours, so the light areas grow. Pattern: Template Method (concrete B5NeighbourhoodFilter).
"
Class {
	#name : 'B5DilateFilter',
	#superclass : 'B5NeighbourhoodFilter',
	#category : 'Bloc5-Image',
	#package : 'Bloc5',
	#tag : 'Image'
}

{ #category : 'applying' }
B5DilateFilter >> colorAmong: aCollectionOfColors [

	^ aCollectionOfColors detectMax: #brightness
]

{ #category : 'accessing' }
B5DilateFilter >> filterName [

	^ #dilate
]
