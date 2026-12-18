// `shared` lets several threads change the same counter.
// Writes happen inside a `lock` block; `rlock` is only for reads.

fn bump(shared counter int, n int) {
	for _ in 0 .. n {
		lock counter {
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
