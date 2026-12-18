// FizzBuzz: check the "both" case before the single cases.

fn fizzbuzz(n int) string {
	if n % 3 == 0 && n % 5 == 0 {
		return 'fizzbuzz'
	} else if n % 3 == 0 {
		return 'fizz'
	} else if n % 5 == 0 {
		return 'buzz'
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
