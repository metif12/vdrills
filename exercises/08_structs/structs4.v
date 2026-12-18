// Goal: let Dog reuse Animal's field and method.
// Embedding means writing the struct type without a field name.

struct Animal {
	name string
}

fn (a Animal) describe() string {
	return 'animal: ' + a.name
}

struct Dog {
	animal Animal
	breed  string
}

fn main() {
	d := Dog{
		animal: Animal{ name: 'Rex' }
		breed:  'lab'
	}
	println(d.describe())
	assert d.name == 'Rex'
}
// I AM NOT DONE
