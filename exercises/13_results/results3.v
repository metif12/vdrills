// Goal: inside a function returning a result, `!` forwards a
// failure to the caller. `double_half` calls a result function
// without the `!`, so it does not compile.

fn half(n int) !int {
	if n % 2 != 0 {
		return error('odd number: ${n}')
	}
	return n / 2
}

fn double_half(n int) !int {
	h := half(n)
	return half(h)
}

fn main() {
	good := double_half(8) or { -1 }
	assert good == 2

	bad := double_half(6) or { -1 }
	assert bad == -1

	println('propagation ok')
}
// I AM NOT DONE
