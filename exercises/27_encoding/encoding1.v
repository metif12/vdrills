// Base64 turns bytes into plain ASCII text so they can travel
// through text-only formats. `encode_str` encodes a string and
// `decode_str` turns it back. Encoding is already correct, but the
// program decodes the wrong text: fix the decode call.

import encoding.base64

fn main() {
	message := 'V rocks'
	encoded := base64.encode_str(message)
	println('encoded: ${encoded}')
	assert encoded == 'ViByb2Nrcw=='
	decoded := base64.decode_str(message)
	println('decoded: ${decoded}')
	assert decoded == message
}

// I AM NOT DONE
