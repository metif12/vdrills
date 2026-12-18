// Goal: create a Point at (1, 2).
// Struct fields are set by name.

struct Point {
	x int
	y int
}

fn main() {
	p := Point{ x: 1, z: 2 }
	assert p.x == 1
	assert p.y == 2
	println(p)
}
// I AM NOT DONE
