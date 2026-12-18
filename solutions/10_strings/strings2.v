// Goal: strings come with methods such as trim_space(), split()
// and to_upper().

fn main() {
	line := '  apples, bananas, cherries  '
	cleaned := line.trim_space()
	parts := cleaned.split(', ')

	assert parts.len == 3
	assert parts[0].to_upper() == 'APPLES'
	assert parts[2] == 'cherries'
	assert cleaned.contains('bananas')

	println(parts)
}
