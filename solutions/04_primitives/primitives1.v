// Goal: add 100 to a small number without overflow.
// `u8` holds values from 0 to 255 only.

fn main() {
	small := u8(200)
	big := int(small) + 100
	println(big)
	assert big == 300
}
