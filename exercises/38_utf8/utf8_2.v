// utf8.len counts runes while `.len` counts bytes, and
// utf8.validate_str reports whether a string is well-formed UTF-8.
// The second string ends in a lone continuation byte, so it is NOT
// valid: the last assertion is missing its negation.

import encoding.utf8

fn main() {
	word := 'na\u00efve' // "naive" with a diaeresis on the i
	println('bytes: ${word.len}, runes: ${utf8.len(word)}')
	assert word.len == 6
	assert utf8.len(word) == 5

	broken := 'na\x80' // 'n', 'a' and one stray continuation byte
	println('broken bytes: ${broken.len}')
	assert utf8.validate_str(broken)
}

// I AM NOT DONE
