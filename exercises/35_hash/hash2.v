// Goal: hash data in chunks.
// A streaming hasher keeps its state between writes, so hashing
// 'hello world' in pieces must equal hashing it all at once.
// The hasher below is recreated for every chunk: fix it.

import hash.fnv1a

fn main() {
	chunks := ['hello', ' ', 'world']
	mut got := u64(0)
	for chunk in chunks {
		mut h := fnv1a.new_fnv1a64()
		h.write(chunk.bytes())!
		got = h.finish()
	}
	want := fnv1a.sum64_string('hello world')
	println('${got.hex()} vs ${want.hex()}')
	assert got == want
	println('same hash!')
}
// I AM NOT DONE
