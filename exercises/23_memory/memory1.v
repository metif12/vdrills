// `&x` is a pointer to x. A function that takes `&int` shares the
// caller's variable, so it can change it. `swap` should exchange the
// values, but it loses one of them: fix the body.

fn swap(a &int, b &int) {
	unsafe {
		*a = *b
		*b = *a
	}
}

fn main() {
	mut x := 1
	mut y := 2
	swap(x, y)
	assert x == 2
	assert y == 1
	println('x = $x, y = $y')
}

// I AM NOT DONE
