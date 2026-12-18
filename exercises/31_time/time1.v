// Parse a UTC RFC 3339 timestamp and check its calendar fields, its
// epoch value and its formatted output. Nothing local is involved, so
// the checks give the same answer in every timezone.
import time

fn main() {
	t := time.parse_rfc3339('2024-01-02T03:04:05Z')!
	assert t.year == 2024
	assert t.month == 1
	assert t.day == 2
	assert t.hour == 3
	assert t.minute == 4
	assert t.second == 5

	// unix() counts seconds, unix_milli() counts milliseconds.
	assert t.unix() == 1704164645000
	assert t.unix_milli() == 1704164645000
	assert t.format_rfc3339() == '2024-01-02T03:04:05.000Z'
	println('parsed ${t.format_rfc3339()}')
}

// I AM NOT DONE
