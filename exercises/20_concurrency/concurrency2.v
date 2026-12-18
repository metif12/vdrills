// A channel moves values between threads. This one carries ints,
// so the worker must send an int. Receive the value in main and print it.

fn worker(ch chan int) {
	ch <- 'five'
}

fn main() {
	ch := chan int{cap: 1}
	spawn worker(ch)
	got := <-ch
	assert got == 5
	println('got $got')
}

// I AM NOT DONE
