// `regex.regex_opt` compiles a pattern into a reusable regex, or
// returns an error if the pattern is invalid. `find_all_str` returns
// every match and `replace_simple` replaces them all. `\d` matches a
// single digit and `+` means "one or more": fix the pattern so whole
// numbers match.

import regex

fn main() {
	text := 'order 66 and order 42'
	mut re := regex.regex_opt(r'\d') or { panic(err) }
	numbers := re.find_all_str(text)
	println('numbers: ${numbers}')
	replaced := re.replace_simple(text, '#')
	println('replaced: ${replaced}')
	assert numbers == ['66', '42']
	assert replaced == 'order # and order #'
}

// I AM NOT DONE
