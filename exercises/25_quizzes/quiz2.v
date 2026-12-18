// Count how often each word appears. Splitting the text gives the
// words; a map from word to count stores the tallies.
// The count for a repeated word is wrong: fix the update.

fn word_count(text string) map[string]int {
	mut counts := map[string]int{}
	for word in text.split(' ') {
		counts[word] = 1
	}
	return counts
}

fn main() {
	counts := word_count('the cat and the hat')
	assert counts['the'] == 2
	assert counts['cat'] == 1
	assert counts['hat'] == 1
	assert counts.len == 4
	println(counts)
}

// I AM NOT DONE
