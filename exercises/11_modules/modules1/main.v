// Goal: a bigger program is split into modules. Each module lives
// in its own folder and is used through its name.
// `greeting` is imported - call its function through the module.

import greeting

fn main() {
	message := hello('V')
	assert message == 'Hello, V!'
	println(message)
}
// I AM NOT DONE
