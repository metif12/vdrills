// Goal: print `v drills` with an uppercase V.
// V strings are immutable, but you can build a new one.

fn main() {
	s := 'v drills'
	first := `V`
	fixed := first.str() + s[1..]
	assert fixed == 'V drills'
	println(fixed)
}
