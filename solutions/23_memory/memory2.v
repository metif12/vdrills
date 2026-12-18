// `sizeof` returns how many bytes a type occupies.
// Reading or writing memory through a pointer needs an `unsafe` block.

fn main() {
	assert sizeof(u8) == 1
	assert sizeof(u16) == 2
	assert sizeof(u32) == 4
	assert sizeof(u64) == 8

	mut n := 7
	p := &n
	unsafe {
		*p = 8
	}
	assert n == 8
	println('memory checks passed')
}
