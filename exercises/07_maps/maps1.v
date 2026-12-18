// Goal: look up a player who is not in the map.
// `or { ... }` gives the value to use when the key is missing.

fn main() {
	scores := {
		'ada':   10
		'grace': 20
	}
	score := scores['alan'] or { 99 }
	assert score == 0
	assert scores['ada'] == 10
	println(score)
}
// I AM NOT DONE
