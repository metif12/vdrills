// FizzBuzz: multiples of 3 give 'fizz', multiples of 5 give 'buzz',
// multiples of both give 'fizzbuzz', everything else gives the number.
// The order of the branches matters: fix the function.

fn fizzbuzz(n int) string {
	if n % 3 == 0 {
		return 'fizz'
	} else if n % 5 == 0 {
		return 'buzz'
	} else if n % 3 == 0 && n % 5 == 0 {
		return 'fizzbuzz'
	}
	return '${n}'
}

fn main() {
	assert fizzbuzz(3) == 'fizz'
	assert fizzbuzz(5) == 'buzz'
	assert fizzbuzz(15) == 'fizzbuzz'
	assert fizzbuzz(7) == '7'
	println('fizzbuzz checks passed')
}

// I AM NOT DONE
