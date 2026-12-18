// Encode the Person struct to JSON with json2.encode.
// The expected text lists the fields in declaration order.
// Fix the encode call: it currently encodes only the name.

import x.json2

struct Person {
	name string
	age  int
}

fn main() {
	p := Person{ name: 'Ada', age: 36 }
	text := json2.encode(p.name)
	assert text == '{"name":"Ada","age":36}'
	println(text)
}

// I AM NOT DONE
