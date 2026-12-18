// Checksum report: hash every item with SHA-256 and report the unique
// hex digests in sorted order. Equal items must collapse to one digest.
import crypto.sha256

fn main() {
	items := ['fig', 'apple', 'fig', 'pear']
	mut digests := []string{cap: items.len}
	for item in items {
		digests << sha256.hexhash(item)
	}

	// Keep only the first of each run of equal digests.
	mut unique := []string{}
	for d in digests {
		if unique.len == 0 || unique.last() != d {
			unique << d
		}
	}
	unique.sort()

	assert digests.len == 4
	assert unique.len == 3
	println('${unique.len} unique checksums')
}

// I AM NOT DONE
