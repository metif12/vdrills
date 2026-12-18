// Goal: take the middle three items out of `nums`.
// A slice `nums[start..end]` includes start but not end.

fn main() {
	nums := [1, 2, 3, 4, 5]
	mid := nums[1..3]
	assert mid.len == 3
	assert mid[2] == 4
	println(mid)
}
// I AM NOT DONE
