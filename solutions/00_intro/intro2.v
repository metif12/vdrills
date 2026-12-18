// Goal: print the name of the running program.
// The `os` module is not available until you import it.

import os

fn main() {
	println('running: ' + os.args[0])
}
