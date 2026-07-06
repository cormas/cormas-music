Class {
	#name : 'CMMusicalModel',
	#superclass : 'CMModel',
	#category : 'Cormas-Music',
	#package : 'Cormas-Music'
}

{ #category : 'initialization' }
CMMusicalModel >> newSimulationContext [

	^ CMSimulationContextWithMusic new 
]
