// Goal: a sum type holds one of several structs. In a match arm
// the value is smart cast, so only that struct's fields are valid.
type Shape = Circle | Rect

struct Circle {
	radius f64
}

struct Rect {
	width  f64
	height f64
}

fn area(s Shape) f64 {
	return match s {
		Circle {
			s.radius * s.radius
		}
		Rect {
			s.width * s.height
		}
	}
}

fn main() {
	assert area(Circle{ radius: 2 }) == 4
	assert area(Rect{ width: 2, height: 3 }) == 6
	println('areas ok')
}
