// Goal: an interface value can hold any struct that implements
// it, and one function can then work for all of them.
// `describe` only accepts Dog - make it accept any Speaker.

interface Speaker {
	speak() string
}

struct Dog {}

struct Cat {}

fn (d Dog) speak() string {
	return 'woof'
}

fn (c Cat) speak() string {
	return 'meow'
}

fn speak_twice(s Dog) string {
	return '${s.speak()} ${s.speak()}'
}

fn main() {
	speakers := [Speaker(Dog{}), Speaker(Cat{})]
	assert speak_twice(speakers[0]) == 'woof woof'
	assert speak_twice(speakers[1]) == 'meow meow'
	println('speakers ok')
}
// I AM NOT DONE
