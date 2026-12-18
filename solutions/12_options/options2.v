// Goal: an optional value must be handled before use, with
// `if x := ...` or `or { fallback }`.

fn first_even(nums []int) ?int {
	for n in nums {
		if n % 2 == 0 {
			return n
		}
	}
	return none
}

fn main() {
	if n := first_even([3, 5, 8]) {
		assert n == 8
	} else {
		assert false
	}

	fallback := first_even([1, 3]) or { -1 }
	assert fallback == -1

	println('options handled')
}
