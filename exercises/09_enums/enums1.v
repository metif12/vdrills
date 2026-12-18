// Goal: an enum is a fixed set of named values. A match over an
// enum must handle every value, or the compiler refuses to build.
// Add the missing branch, then run the program.

enum Direction {
	north
	east
	south
	west
}

fn turn_right(d Direction) Direction {
	return match d {
		.north { .east }
		.east { .south }
		.south { .west }
	}
}

fn main() {
	assert turn_right(.north) == .east
	assert turn_right(.south) == .west
	assert turn_right(.west) == .north
	println('turned right')
}

// I AM NOT DONE
