Class {
	#name : 'CMSimulationContextWithMusic',
	#superclass : 'CMSimulationContext',
	#instVars : [
		'dsp'
	],
	#category : 'Cormas-Music',
	#package : 'Cormas-Music'
}

{ #category : 'accessing' }
CMSimulationContextWithMusic >> dsp [

	^ dsp
]

{ #category : 'initialization' }
CMSimulationContextWithMusic >> initialize [

	super initialize.
	self initializeDsp 
]

{ #category : 'initialization' }
CMSimulationContextWithMusic >> initializeDsp [

	| synth |
	synth := ElecGuitar new freq: #ElecGuitarFreq; trigger: #ElecGuitarTrigger.
	dsp := synth asDsp.

	dsp init.
	dsp start.

	
]

{ #category : 'displaying' }
CMSimulationContextWithMusic >> stopDsp [

	dsp stop
]
