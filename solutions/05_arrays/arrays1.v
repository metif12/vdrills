// Goal: print the last item of a fixed-size array.
// Indexes start at 0, so the last index is len - 1.

fn main() {
	mut nums := [3]int{}
	nums[0] = 5
	nums[1] = 10
	nums[2] = 15
	last := nums[nums.len - 1]
	println(last)
}
