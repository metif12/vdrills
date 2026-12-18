// Goal: make `inc` really increase the counter.
// The method changes the struct, so the receiver must allow it.

struct Counter {
mut:
	value int
}

fn (c Counter) inc() {
	c.value++
}

fn main() {
	mut c := Counter{}
	c.inc()
	c.inc()
	assert c.value == 2
	println(c.value)
}
// I AM NOT DONE
