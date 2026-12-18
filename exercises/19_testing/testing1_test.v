// Tests in V are plain functions whose names start with `test_`,
// and they only run from files ending in `_test.v`.
// Rename the function below so `v test` actually runs it.

fn add(a int, b int) int {
	return a + b
}

fn check_add() {
	assert add(2, 2) == 4
}

// I AM NOT DONE
