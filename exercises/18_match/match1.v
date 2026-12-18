// This program sorts numbers into buckets with `match`.
// Fix the range arm so 99 lands in the "tens" bucket, not in `else`.
// Remember: `10...99` includes both 10 and 99.

fn bucket(n int) string {
	return match n {
		0...9 { 'ones' }
		10...98 { 'tens' }
		else { 'hundreds or more' }
	}
}

fn main() {
	assert bucket(0) == 'ones'
	assert bucket(9) == 'ones'
	assert bucket(10) == 'tens'
	assert bucket(99) == 'tens'
	assert bucket(100) == 'hundreds or more'
	println('bucket checks passed')
}

// I AM NOT DONE
