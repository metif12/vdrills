// Goal: let Dog reuse Animal's field and method.
// Embedding means writing the struct type without a field name.

struct Animal {
	name string
}

fn (a Animal) describe() string {
	return 'animal: ' + a.name
}

struct Dog {
	Animal
	breed string
}

fn main() {
	d := Dog{
		Animal: Animal{ name: 'Rex' }
		breed:  'lab'
	}
	println(d.describe())
	assert d.name == 'Rex'
}
