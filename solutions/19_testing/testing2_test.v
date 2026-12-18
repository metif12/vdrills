// A test file can hold several tests, each with several asserts.
// Starting lo at nums[0] makes the helper correct for every list.

fn min_max(nums []int) (int, int) {
	mut lo := nums[0]
	mut hi := nums[0]
	for n in nums {
		if n < lo {
			lo = n
		}
		if n > hi {
			hi = n
		}
	}
	return lo, hi
}

fn test_min_max() {
	lo, hi := min_max([3, -1, 7, 2])
	assert lo == -1
	assert hi == 7
}

fn test_single() {
	lo, hi := min_max([5])
	assert lo == 5
	assert hi == 5
}
