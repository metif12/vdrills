module stats

pub fn average(nums []int) int {
	if nums.len == 0 {
		return 0
	}
	mut total := 0
	for n in nums {
		total += n
	}
	return total / nums.len
}
