// Goal: add 5 to `total`.
// `:=` declares a new variable; `=` updates an existing one.

fn main() {
	mut total := 10
	total += 5
	assert total == 15
}
