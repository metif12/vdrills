// `spawn` runs a function on another thread and gives back a handle.
// The handle is not the result: call `wait()` on it to get the value.
// Fix the assert so it checks the squared number.

fn square(n int) int {
	return n * n
}

fn main() {
	t := spawn square(9)
	assert t == 81
	println('square done')
}

// I AM NOT DONE
