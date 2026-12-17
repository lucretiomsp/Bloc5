"
I load font files for p5js **loadFont(path)**: I read a TrueType, OpenType or collection file (.ttf, .otf, .ttc), tell Bloc about the faces in it and answer a B5Font of the family found in the file.

Pattern: **Factory** (I build B5Fonts from a file) and **Facade** over the font manager of Bloc (AeFontManager) and its FreeType library, so no other class knows them. I have no state: the registry of fonts is the one of Bloc, which is what the text elements already look at when they are given a family name. Once a file is loaded, `textFont: 'Family name'` works for every B5Text, and the bold and italic faces of the family are used if their files were loaded too.

Usage:
```
| loader font |
loader := B5FontLoader new.
font := loader load: '/Library/Fonts/OpenSans-Regular.ttf'.   ""a B5Font, size 16""
loader load: '/Library/Fonts/OpenSans-Bold.ttf'.               ""same family: its bold face""
loader loadAllIn: '/Library/Fonts' asFileReference.            ""a collection of fonts, one per family""
loader availableFamilies.
```

A file that does not exist or holds no face signals B5FontLoadError.
"
Class {
	#name : 'B5FontLoader',
	#superclass : 'Object',
	#category : 'Bloc5-Text',
	#package : 'Bloc5',
	#tag : 'Text'
}

{ #category : 'accessing' }
B5FontLoader >> availableFamilies [
	"The names of the families Bloc can draw, the loaded ones included, sorted"

	^ self manager familyNames asArray sorted
]

{ #category : 'testing' }
B5FontLoader >> includesFamily: aString [

	^ self manager includesFamilyName: aString
]

{ #category : 'loading' }
B5FontLoader >> load: aPathOrFileReference [
	"p5js loadFont(path): register the faces of the file and answer a regular B5Font of its first family, in the default size"

	^ B5Font family: (self familiesOfFile: aPathOrFileReference asFileReference) first
]

{ #category : 'loading' }
B5FontLoader >> loadAllIn: aDirectoryReference [
	"Load every font file (.ttf .otf .ttc) of the directory, not its subdirectories. Answer one B5Font per family found, in file order. A file that cannot be read is skipped: a directory of fonts often holds a few strange ones"

	| families |
	families := OrderedCollection new.
	(aDirectoryReference asFileReference files select: [ :each | self isFontFile: each ]) do: [ :file |
		[ families addAll: (self familiesOfFile: file) ]
			on: B5FontLoadError
			do: [ :error | error return ] ].
	^ families asSet asArray sorted collect: [ :each | B5Font family: each ]
]

{ #category : 'private' }
B5FontLoader >> familiesOfFile: aFileReference [
	"Register every face of the file in the manager and answer the family names, without repetition and in file order"

	| families |
	aFileReference isFile ifFalse: [
		^ B5FontLoadError signal: 'No font file at ' , aFileReference fullName ].
	families := OrderedCollection new.
	[ self manager freetypeLibrary
		fastReadFacesOn: aFileReference
		do: [ :face :index |
			self manager
				registerFace: face
				entry: (AeFileFaceEntry new
						 location: aFileReference;
						 index: index;
						 yourself).
			(families includes: face familyName) ifFalse: [ families add: face familyName ] ] ]
		on: Error
		do: [ :error | ^ B5FontLoadError signal: aFileReference fullName , ' is not a font: ' , error messageText ].
	families ifEmpty: [ ^ B5FontLoadError signal: 'No face in ' , aFileReference fullName ].
	^ families
]

{ #category : 'testing' }
B5FontLoader >> isFontFile: aFileReference [

	^ #( 'ttf' 'otf' 'ttc' ) includes: aFileReference extension asLowercase
]

{ #category : 'private' }
B5FontLoader >> manager [

	^ AeFontManager globalInstance
]
