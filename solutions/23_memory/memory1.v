// `&x` is a pointer to x. A function that takes `&int` shares the
// caller's variable, so it can change it. Swapping needs a temporary.

fn swap(a &int, b &int) {
	unsafe {
		tmp := *a
		*a = *b
		*b = tmp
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
