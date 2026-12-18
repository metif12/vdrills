// Goal: a generic function works for many types at once.

fn first[T](items []T) T {
	return items[0]
}

fn main() {
	assert first([10, 20, 30]) == 10
	assert first(['a', 'b']) == 'a'
	println('first ok')
}
