// The producer sends 1, 2, 3, 4, 5 and then closes the channel.
// The consumer adds up every value it receives; `<-ch or { break }`
// stops once the channel is closed. Remove the early exit.

fn produce(ch chan int) {
	for i in 1 .. 6 {
		ch <- i
	}
	ch.close()
}

fn main() {
	ch := chan int{cap: 5}
	spawn produce(ch)
	mut sum := 0
	for {
		v := <-ch or { break }
		if v == 3 {
			break
		}
		sum += v
	}
	assert sum == 15
	println('sum: $sum')
}

// I AM NOT DONE
