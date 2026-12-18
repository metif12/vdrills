// Goal: V has a single loop keyword, `for`, for ranges, arrays
// and while-style loops.

fn main() {
	numbers := [10, 20, 30, 40]

	mut total := 0
	for i in 0 .. numbers.len {
		total += numbers[i]
	}
	assert total == 100

	mut countdown := 3
	for countdown > 0 {
		countdown--
	}
	assert countdown == 0

	println('iteration ok')
}
