Class {
	#name : 'CMSimulationContextWithMusic',
	#superclass : 'CMSimulationContext',
	#instVars : [
		'dsp',
		'sampleNames'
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

	| synth sampler |
	sampler := TpSampler new pathToFolder: '/Users/zaitsev/Documents/Projects/domenico-cormas-sound/'.

	sampleNames := sampler sampleNamesSorted.

	dsp := sampler asDsp.

	"synth := ElecGuitar new freq: #ElecGuitarFreq; trigger: #ElecGuitarTrigger.
	dsp := synth asDsp."

	dsp init.
	dsp start.

	
]

{ #category : 'as yet unclassified' }
CMSimulationContextWithMusic >> playSampleNamed: aString note: aNumber [

	| index |
	index := sampleNames indexOf: aString.
	dsp playNote: aNumber prefix: 'tpSampler' dur: 2.
]

{ #category : 'displaying' }
CMSimulationContextWithMusic >> stopDsp [

	dsp stop
]
