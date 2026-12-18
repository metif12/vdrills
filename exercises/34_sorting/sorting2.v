// Goal: sort structs by a field.
// sort_with_compare takes a comparator that returns a negative number
// when the first value should come first, and a positive one when it should not.
// The comparator below has the sign backwards: fix it.

struct Person {
	name string
	age  int
}

fn main() {
	mut people := [Person{'Ada', 36}, Person{'Linus', 54}, Person{'Grace', 45}]
	people.sort_with_compare(fn (a &Person, b &Person) int {
		return b.age - a.age
	})
	assert people.map(it.name) == ['Ada', 'Grace', 'Linus']
	println(people)
}
// I AM NOT DONE
