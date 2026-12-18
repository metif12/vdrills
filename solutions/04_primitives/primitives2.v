// Goal: check that 0.1 + 0.2 is close to 0.3.
// Floats are not exact, so compare them with a tolerance.

import math

fn main() {
	sum := 0.1 + 0.2
	println(sum)
	assert math.abs(sum - 0.3) < 0.000001
}
