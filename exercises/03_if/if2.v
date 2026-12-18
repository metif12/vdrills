// Goal: use `if` as an expression that produces a value.
// An `if` used as a value needs both branches.

fn main() {
	x := 7
	parity := if x % 2 == 0 { 'even' }
	assert parity == 'odd'
	println(parity)
}
// I AM NOT DONE
