// V calls C directly. `#include` brings in a C header, and a
// `fn C.name(...)` declaration tells V the C signature.
// `C.sqrt` is called below but never declared: add its declaration.

#include <math.h>

fn main() {
	result := C.sqrt(81.0)
	assert result == 9.0
	println('sqrt(81) = $result')
}

// I AM NOT DONE
