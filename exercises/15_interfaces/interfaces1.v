// Goal: a struct implements an interface by having every method
// the interface declares. `Shape` needs `area`, but Circle has
// `surface` - align the method with the interface.

interface Shape {
	area() f64
}

struct Circle {
	radius f64
}

fn (c Circle) surface() f64 {
	return 3.14 * c.radius * c.radius
}

fn main() {
	s := Shape(Circle{ radius: 2 })
	assert s.area() > 12
	println('shape ok')
}
// I AM NOT DONE
