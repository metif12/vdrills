// Goal: return both the quotient and the remainder.
// `divmod` promises two return values.

fn divmod(a int, b int) (int, int) {
	return a / b
}

fn main() {
	q, r := divmod(7, 2)
	assert q == 3
	assert r == 1
	println('7 / 2 = ' + q.str() + ' remainder ' + r.str())
}
// I AM NOT DONE
