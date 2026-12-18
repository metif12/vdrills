// Goal: remove bob from the map, then sum what is left.
// `delete` removes one key from a map.

fn main() {
	mut scores := map[string]int{}
	scores['ada'] = 10
	scores['bob'] = 5
	scores['grace'] = 20
	scores.delete('bob')
	mut total := 0
	for _, value in scores {
		total += value
	}
	assert total == 30
	println(total)
}
