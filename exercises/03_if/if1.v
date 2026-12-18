// Goal: give each score the right grade.
// Check the ranges: a score of 85 should earn a B.

fn grade(score int) string {
	if score >= 90 {
		return 'A'
	} else if score > 90 {
		return 'B'
	}
	return 'C'
}

fn main() {
	assert grade(95) == 'A'
	assert grade(85) == 'B'
	assert grade(50) == 'C'
	println('grades ok')
}
// I AM NOT DONE
