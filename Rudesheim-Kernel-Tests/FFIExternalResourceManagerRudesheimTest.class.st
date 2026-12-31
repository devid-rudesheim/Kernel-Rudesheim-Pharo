Class {
	#name : 'FFIExternalResourceManagerRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Kernel-Tests',
	#package : 'Rudesheim-Kernel-Tests'
}

{ #category : 'tests' }
FFIExternalResourceManagerRudesheimTest >> testRemoveResourceRudesheim [
	|
		resource
	|

	resource := Object new.

	FFIExternalResourceManager
		addResource:	resource
		executor:	Object new.

	self
		assert:
		(
			FFIExternalResourceManager uniqueInstance
				includes:	resource
		).

	FFIExternalResourceManager uniqueInstance
		removeResourceRudesheim:	resource.

	self
		deny:
		(
			FFIExternalResourceManager uniqueInstance
				includes:	resource
		).
]

{ #category : 'tests' }
FFIExternalResourceManagerRudesheimTest >> testRemoveResourceRudesheimOfUnregisteredObject [
	|
		resource
	|

	resource := Object new.

	FFIExternalResourceManager uniqueInstance
		removeResourceRudesheim:	resource.

	self
		deny:
		(
			FFIExternalResourceManager uniqueInstance
				includes:	resource
		).
]
