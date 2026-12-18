// Goal: a bigger program is split into modules. Each module lives
// in its own folder and is used through its name.

import greeting

fn main() {
	message := greeting.hello('V')
	assert message == 'Hello, V!'
	println(message)
}
