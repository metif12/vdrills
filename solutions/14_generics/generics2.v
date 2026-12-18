// Goal: a generic struct stores a value of any type, and a method
// on it must repeat the type parameter in the receiver.

struct Box[T] {
	value T
}

fn (b Box[T]) get() T {
	return b.value
}

fn main() {
	numbers := Box[int]{ value: 7 }
	assert numbers.get() == 7

	words := Box[string]{ value: 'v' }
	assert words.get() == 'v'

	println('boxes ok')
}
