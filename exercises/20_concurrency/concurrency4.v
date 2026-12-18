// `shared` lets several threads change the same counter.
// Writes must happen inside a `lock` block; `rlock` is only for reads.
// The counter should reach 200 after both threads finish.

fn bump(shared counter int, n int) {
	for _ in 0 .. n {
		rlock counter {
			counter++
		}
	}
}

fn main() {
	shared total := int(0)
	t1 := spawn bump(shared total, 100)
	t2 := spawn bump(shared total, 100)
	t1.wait()
	t2.wait()
	rlock total {
		assert total == 200
		println('total: $total')
	}
}

// I AM NOT DONE
