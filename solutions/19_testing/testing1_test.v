// Tests in V are plain functions whose names start with `test_`,
// and they only run from files ending in `_test.v`.

fn add(a int, b int) int {
	return a + b
}

fn test_add() {
	assert add(2, 2) == 4
}
