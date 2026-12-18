// `$for field in T.fields` walks each field of T at compile time.
// `field.name` is the name of the current field.

struct Point {
	x int
	y int
}

fn summary[T]() string {
	mut names := []string{}
	$for field in T.fields {
		names << field.name
	}
	return names.join(', ')
}

fn main() {
	assert summary[Point]() == 'x, y'
	println(summary[Point]())
}
