// Base64 turns bytes into plain ASCII text so they can travel
// through text-only formats. `encode_str` encodes a string and
// `decode_str` turns it back.

import encoding.base64

fn main() {
	message := 'V rocks'
	encoded := base64.encode_str(message)
	println('encoded: ${encoded}')
	assert encoded == 'ViByb2Nrcw=='
	decoded := base64.decode_str(encoded)
	println('decoded: ${decoded}')
	assert decoded == message
}
