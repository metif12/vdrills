// Goal: practice the math module.
// math.sqrt returns the square root, math.pow(x, y) is x to the y,
// and math.min/max pick the smaller/larger of two values.
// Some asserts below fail: fix the calls until the program prints its message.

import math

fn main() {
	// The hypotenuse of a 3-4-5 triangle.
	h := math.sqrt(3 * 3 + 4 * 4)
	assert h == 5.0

	// The distance of -7 from 0.
	assert math.abs(-7) == 7

	// The largest and the smallest of the two numbers.
	assert math.min(12, 40) == 40
	assert math.max(12, 40) == 12

	// 2 to the power of 10.
	assert int(math.pow(10, 2)) == 1024

	println('math checks passed')
}
// I AM NOT DONE
