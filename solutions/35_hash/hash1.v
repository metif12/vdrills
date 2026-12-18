// Goal: hash a string with FNV-1a and check the result.
// hash.fnv1a.sum32_string returns a 32-bit hash as a u32,
// and .hex() prints it in hexadecimal.

import hash.fnv1a

fn main() {
	got := fnv1a.sum32_string('hello')
	println('hash = ${got.hex()}')
	assert got.hex() == '4f9f2cab'
	println('match!')
}
