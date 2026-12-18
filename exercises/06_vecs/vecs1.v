// Goal: collect three names in a list.
// Appending to a list needs a mutable variable.

fn main() {
	names := []string{}
	names << 'ada'
	names << 'grace'
	names << 'alan'
	assert names.len == 3
	println(names)
}
// I AM NOT DONE
