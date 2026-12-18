// SHA-256 turns any input into a fixed 32-byte digest, returned by
// `hexhash` as 64 lowercase hex characters.

import crypto.sha256

fn main() {
	input := 'hello'
	digest := sha256.hexhash(input)
	println('sha256: ${digest}')
	assert digest.len == 64
	assert digest == '2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824'
}
