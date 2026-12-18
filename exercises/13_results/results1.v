// Goal: a function that can fail returns a result type `!int` and
// reports the problem with `return error('...')`.
// `check_age` returns an error, but its signature says it cannot.

fn check_age(age int) int {
	if age < 0 {
		return error('age cannot be negative')
	}
	return age
}

fn main() {
	ok := check_age(20) or { -1 }
	assert ok == 20

	bad := check_age(-1) or { 0 }
	assert bad == 0

	println('age ok')
}
// I AM NOT DONE
