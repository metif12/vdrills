// A Queue is first-in, first-out: `push` adds at the back, `pop`
// removes from the front, and `peek` looks at the front without
// removing it.

import datatypes

fn main() {
	mut line := datatypes.Queue[string]{}
	line.push('alice')
	line.push('bob')
	line.push('carol')
	mut served := []string{}
	for !line.is_empty() {
		next := line.peek() or { break }
		line.pop() or { break }
		served << next
	}
	println('served: ${served}')
	assert served == ['alice', 'bob', 'carol']
	assert line.is_empty()
}
