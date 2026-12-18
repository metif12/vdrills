// Goal: a function literal is a value you can store and call
// later. Its parameter types and return type are part of the
// literal. `add` is missing its return type - fix it.

fn main() {
	double := fn (x int) int {
		return x * 2
	}

	add := fn (a int, b int) {
		return a + b
	}

	assert double(4) == 8
	assert add(2, 3) == 5

	println('closures ok')
}
// I AM NOT DONE
