// Goal: sort slices with the builtin methods.
// .sort() sorts a slice in place, while .sorted() returns a new sorted copy.
// The second assert fails: make the whole program pass.

fn main() {
	nums := [42, 7, 19, 3]
	sorted := nums.sorted()
	assert sorted == [3, 7, 19, 42]
	assert nums == [3, 7, 19, 42]

	mut names := ['V', 'Go', 'Rust', 'C']
	names.sort()
	assert names == ['C', 'Go', 'Rust', 'V']

	println('sorted!')
}
// I AM NOT DONE
