// A Stack is last-in, first-out: the item pushed last is popped
// first. Pushing needs a mutable stack, and `pop` returns a result
// that must be handled.

import datatypes

fn main() {
	mut stack := datatypes.Stack[int]{}
	stack.push(1)
	stack.push(2)
	stack.push(3)
	mut popped := []int{}
	for !stack.is_empty() {
		popped << stack.pop() or { break }
	}
	println('popped: ${popped}')
	assert popped == [3, 2, 1]
}
