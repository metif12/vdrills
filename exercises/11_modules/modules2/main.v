// Goal: modules hide their internals. Only declarations marked
// `pub` can be used from another module.
// `stats.average` is called from main, so it must be public.

import stats

fn main() {
	assert stats.average([2, 4, 6]) == 4
	println('average ok')
}
// I AM NOT DONE
