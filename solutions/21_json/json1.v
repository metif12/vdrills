// Decode the JSON text into a Server with json2.decode.
// json2 matches JSON keys to struct field names exactly.

import x.json2

struct Server {
	hostname string
	port     int
}

fn main() {
	raw := '{"hostname":"example.com","port":443}'
	s := json2.decode[Server](raw) or { panic(err) }
	assert s.hostname == 'example.com'
	assert s.port == 443
	println('server: $s.hostname:$s.port')
}
