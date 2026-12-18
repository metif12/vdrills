// Goal: give `add` parameters it can actually add.
// Every parameter in V needs a type.

fn add(a int, b int) int {
	return a + b
}

fn main() {
	assert add(2, 3) == 5
}
