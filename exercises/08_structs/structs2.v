// Goal: count two items in the struct.
// Only fields inside a `mut:` block can change.

struct Counter {
	value int
}

fn main() {
	mut c := Counter{}
	c.value += 1
	c.value += 1
	assert c.value == 2
	println(c.value)
}
// I AM NOT DONE
