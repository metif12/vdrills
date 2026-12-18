// Goal: compute 20! exactly with math.big.
// A normal int overflows long before 20!, but a big.Integer keeps growing.
// The loop below builds the wrong number: fix the operation.

import math.big

fn main() {
	mut fact := big.integer_from_int(1)
	for i in 1 .. 21 {
		fact = fact + big.integer_from_int(i)
	}
	expected := big.integer_from_string('2432902008176640000')!
	println('20! = ${fact.str()}')
	assert fact == expected
	println('exact!')
}
// I AM NOT DONE
