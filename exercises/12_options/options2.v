// Goal: an optional value must be handled before use. Use
// `if x := ...` when you need the value, and `or { fallback }`
// when a default is enough. Both calls below are unhandled.

fn first_even(nums []int) ?int {
	for n in nums {
		if n % 2 == 0 {
			return n
		}
	}
	return none
}

fn main() {
	n := first_even([3, 5, 8])
	assert n == 8

	fallback := first_even([1, 3])
	assert fallback == -1

	println('options handled')
}
// I AM NOT DONE
