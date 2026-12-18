// A Stack is last-in, first-out: the item pushed last is popped
// first. Pushing needs a mutable stack, and `pop` returns a result
// that must be handled. Make this compile and keep the LIFO order.

import datatypes

fn main() {
	stack := datatypes.Stack[int]{}
	stack.push(1)
	stack.push(2)
	stack.push(3)
	mut popped := []int{}
	for !stack.is_empty() {
		popped << stack.pop()
	}
	println('popped: ${popped}')
	assert popped == [3, 2, 1]
}

// I AM NOT DONE
