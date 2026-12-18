// `$for field in T.fields` walks each field of T at compile time.
// `field.name` is a field's name; `T.name` is the struct's name.
// Fix the loop so summary[Point]() returns 'x, y'.

struct Point {
	x int
	y int
}

fn summary[T]() string {
	mut names := []string{}
	$for field in T.fields {
		names << T.name
	}
	return names.join(', ')
}

fn main() {
	assert summary[Point]() == 'x, y'
	println(summary[Point]())
}

// I AM NOT DONE
