// Count how often each word appears with a map from word to count.

fn word_count(text string) map[string]int {
	mut counts := map[string]int{}
	for word in text.split(' ') {
		counts[word]++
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
