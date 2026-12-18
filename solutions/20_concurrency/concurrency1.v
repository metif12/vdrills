// `spawn` runs a function on another thread and gives back a handle.
// `wait()` blocks until the thread finishes and returns its value.

fn square(n int) int {
	return n * n
}

fn main() {
	t := spawn square(9)
	result := t.wait()
	assert result == 81
	println('square done')
}
