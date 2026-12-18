// A channel moves values between threads. This one carries ints,
// so the worker sends an int.

fn worker(ch chan int) {
	ch <- 5
}

fn main() {
	ch := chan int{cap: 1}
	spawn worker(ch)
	got := <-ch
	assert got == 5
	println('got $got')
}
