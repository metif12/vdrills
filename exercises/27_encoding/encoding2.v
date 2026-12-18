// `hex.encode` turns bytes into a hex string, two characters per
// byte, and `hex.decode` turns it back. Its optional params struct
// controls the output: `uppercase` and `with_prefix`. The text
// should be plain lowercase hex: fix the encode call.

import encoding.hex

fn main() {
	data := [u8(0xde), 0xad, 0xbe, 0xef]
	encoded := hex.encode(data, uppercase: true)
	println('hex: ${encoded}')
	assert encoded == 'deadbeef'
	decoded := hex.decode(encoded)!
	assert decoded == data
	println('decoded ${decoded.len} bytes')
}

// I AM NOT DONE
