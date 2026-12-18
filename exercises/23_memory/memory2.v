// `sizeof` returns how many bytes a type occupies.
// Reading or writing memory through a pointer needs an `unsafe` block.
// Fix the pointer write so the program compiles.

fn main() {
	assert sizeof(u8) == 1
	assert sizeof(u16) == 2
	assert sizeof(u32) == 4
	assert sizeof(u64) == 8

	mut n := 7
	p := &n
	*p = 8
	assert n == 8
	println('memory checks passed')
}

// I AM NOT DONE
