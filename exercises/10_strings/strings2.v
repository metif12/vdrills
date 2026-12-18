// Goal: strings come with methods such as trim_space(), split()
// and to_upper(). The assertions describe the cleaned line, but
// the code splits the raw line first. Fix it.

fn main() {
	line := '  apples, bananas, cherries  '
	cleaned := line
	parts := cleaned.split(', ')

	assert parts.len == 3
	assert parts[0].to_upper() == 'APPLES'
	assert parts[2] == 'cherries'
	assert cleaned.contains('bananas')

	println(parts)
}
// I AM NOT DONE
