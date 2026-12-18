// Goal: every result must be handled, with `or { ... }` or `!`.
// An empty string is not a number, so count it as 0 and keep
// going instead of stopping the whole loop.

fn to_int(text string) !int {
	if text.len == 0 {
		return error('empty text')
	}
	return text.int()
}

fn main() {
	values := ['3', '7', '', '12']

	mut sum := 0
	for v in values {
		n := to_int(v)
		sum += n
	}
	assert sum == 22

	missing := to_int('') or { -1 }
	assert missing == -1

	println('sum: ${sum}')
}
// I AM NOT DONE
