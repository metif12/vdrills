// Goal: a closure remembers values from the function that made it.
// In V the captured names are listed in square brackets before the
// parameters: fn [n] (x int) int { ... }.
// `make_adder` does not list `n`, so it does not compile.

fn make_adder(n int) fn (int) int {
	return fn (x int) int {
		return x + n
	}
}

fn main() {
	add5 := make_adder(5)
	assert add5(10) == 15

	add2 := make_adder(2)
	assert add2(10) == 12

	println('adders ok')
}
// I AM NOT DONE
