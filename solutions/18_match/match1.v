// This program sorts numbers into buckets with `match`.
// Ranges are inclusive, so the tens bucket is `10...99`.

fn bucket(n int) string {
	return match n {
		0...9 { 'ones' }
		10...99 { 'tens' }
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
