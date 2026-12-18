// Goal: a strings.Builder appends pieces efficiently. Its methods
// change the builder, so the variable must be declared with `mut`.
// This program does not compile - fix the declaration.

import strings

fn main() {
	words := ['V', 'makes', 'tiny', 'binaries']
	sb := strings.new_builder(32)
	for w in words {
		if sb.len > 0 {
			sb.write_string(' ')
		}
		sb.write_string(w)
	}
	sentence := sb.str()
	assert sentence == 'V makes tiny binaries'
	println(sentence)
}
// I AM NOT DONE
