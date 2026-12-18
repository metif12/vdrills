// `$if` is decided at compile time: only one branch is kept.
// `$if T is int` checks a generic type parameter at compile time.

fn name_of[T]() string {
	$if T is int {
		return 'int'
	} $else {
		return 'other'
	}
}

fn main() {
	assert name_of[int]() == 'int'
	assert name_of[string]() == 'other'
	println('comptime checks passed')
}
