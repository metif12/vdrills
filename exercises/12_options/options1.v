// Goal: an optional return type ?int means "an int or nothing".
// Return none when there is no value - 0 is a real number, not
// "missing". The second lookup should find nothing.

fn find(scores map[string]int, key string) ?int {
	if key in scores {
		return scores[key]
	}
	return 0
}

fn main() {
	scores := {
		'v':    10
		'rust': 8
	}
	if s := find(scores, 'v') {
		assert s == 10
	} else {
		assert false
	}
	if _ := find(scores, 'go') {
		assert false
	}
	println('lookup ok')
}
// I AM NOT DONE
