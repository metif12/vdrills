// Goal: a generic function works for many types at once.
// Make `first` generic so it accepts a list of any element type.

fn first(items []int) int {
	return items[0]
}

fn main() {
	assert first([10, 20, 30]) == 10
	assert first(['a', 'b']) == 'a'
	println('first ok')
}
// I AM NOT DONE
