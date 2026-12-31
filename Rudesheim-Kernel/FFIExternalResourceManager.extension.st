Extension { #name : 'FFIExternalResourceManager' }

{ #category : '*Rudesheim-Kernel' }
FFIExternalResourceManager >> removeResourceRudesheim: anObject [
	"for a resource released by hand: its finalizer must not release it again"
	registry
		remove:	anObject
		ifAbsent:
		[
		].
]
