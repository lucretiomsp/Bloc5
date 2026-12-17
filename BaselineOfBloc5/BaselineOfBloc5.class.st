"
Baseline of Bloc5
"
Class {
	#name : 'BaselineOfBloc5',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfBloc5',
	#package : 'BaselineOfBloc5'
}

{ #category : 'baselines' }
BaselineOfBloc5 >> baseline: spec [
	<baseline>
	spec for: #common do: [
		spec
			baseline: 'Bloc'
			with: [ spec repository: 'github://pharo-graphics/Bloc:master/src' ].
		spec
			package: 'Bloc5'
			with: [ spec requires: #('Bloc') ].
		spec
			package: 'Bloc5-Tests'
			with: [ spec requires: #('Bloc5') ].
		spec
			group: 'default' with: #('Bloc5' 'Bloc5-Tests');
			group: 'Core' with: #('Bloc5');
			group: 'Tests' with: #('Bloc5-Tests') ]
]
