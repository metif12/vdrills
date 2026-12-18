// `$if` is decided at compile time: only one branch is kept.
// `$if T is int` checks a generic type parameter at compile time.
// Fix the condition so name_of[int]() returns 'int'.

fn name_of[T]() string {
	$if T is string {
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

// I AM NOT DONE
