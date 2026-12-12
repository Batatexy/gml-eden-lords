function VerifyArrayIndex (array, index) {
	if (index > 0 and index < array_length(array)) {
		return array[index]
	} else {
		return array[0]
	}
}