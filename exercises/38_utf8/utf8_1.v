// A rune is one Unicode code point, stored as 1-4 UTF-8 bytes.
// rune.str() encodes a rune and utf8.decode_rune_at decodes bytes
// back into a rune plus the number of bytes it used. The euro sign
// below starts at byte 1, not byte 2: decode from the right index.

import encoding.utf8

fn main() {
	euro := rune(0x20AC) // the euro sign
	encoded := euro.str()
	assert encoded.len == 3

	text := 'a' + encoded + 'b'
	println('text: ${text.len} bytes')

	decoded, size := utf8.decode_rune_at(text, 2)
	println('decoded: ${decoded}, ${size} bytes')
	assert size == 3
	assert decoded == euro
}

// I AM NOT DONE
