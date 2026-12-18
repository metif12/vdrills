// Goal: interpolation builds a string from variables. In this V
// version only ${name} is replaced inside a string - a bare $name
// stays as literal text. The message below prints the names.

fn main() {
	name := 'V'
	year := 2026
	message := 'I am learning $name in $year'
	assert message == 'I am learning V in 2026'
	println(message)
}
// I AM NOT DONE
