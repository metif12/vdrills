// Goal: update `word` and keep it a string.
// V inferred the type of `word` from its first value.

fn main() {
	mut word := 'hi'
	word = 'hello'
	assert word == 'hello'
}
