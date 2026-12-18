// gzip and zlib both wrap deflate data, but their containers differ:
// a gzip stream starts with the magic bytes 0x1f 0x8b. The code below
// compresses with zlib yet checks for and decodes gzip: use the same
// format on both sides.

import compress.gzip
import compress.zlib

fn main() {
	text := 'same text again and again and again'.bytes()
	compressed := zlib.compress(text) or { panic(err) }

	println('header: ${compressed[0]:02x} ${compressed[1]:02x}')
	assert compressed[0] == 0x1f
	assert compressed[1] == 0x8b

	restored := gzip.decompress(compressed) or { panic(err) }
	assert restored == text
	println('round trip ok')
}

// I AM NOT DONE
