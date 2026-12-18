// Decode the JSON text into a Server with json2.decode.
// json2 matches JSON keys to struct field names exactly, so the
// struct field below is misspelled: rename it to match the JSON.

import x.json2

struct Server {
	host_name string
	port      int
}

fn main() {
	raw := '{"hostname":"example.com","port":443}'
	s := json2.decode[Server](raw) or { panic(err) }
	assert s.host_name == 'example.com'
	assert s.port == 443
	println('server: $s.host_name:$s.port')
}

// I AM NOT DONE
