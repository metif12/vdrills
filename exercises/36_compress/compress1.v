// zlib.compress shrinks bytes into a zlib stream and zlib.decompress
// restores the original bytes. The round trip below decompresses the
// original text instead of the compressed stream: give decompress
// the data it actually expects.

import compress.zlib

fn main() {
	text := 'vdrills vdrills vdrills vdrills'.bytes()
	compressed := zlib.compress(text) or { panic(err) }
	println('plain: ${text.len} bytes, compressed: ${compressed.len} bytes')
	assert compressed.len < text.len

	restored := zlib.decompress(text) or { panic(err) }
	assert restored == text
	println('round trip ok')
}

// I AM NOT DONE
