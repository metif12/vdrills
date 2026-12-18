// Pipeline: generate sends 1, 2, 3 into first; square squares each
// value into second; main adds them up.

fn generate(out chan int) {
	for i in 1 .. 4 {
		out <- i
	}
	out.close()
}

fn square(src chan int, dst chan int) {
	for {
		v := <-src or { break }
		dst <- v * v
	}
	dst.close()
}

fn main() {
	first := chan int{cap: 3}
	second := chan int{cap: 3}
	spawn generate(first)
	spawn square(first, second)
	mut sum := 0
	for {
		sum += <-second or { break }
	}
	assert sum == 14
}
