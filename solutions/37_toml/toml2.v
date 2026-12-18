// toml.decode[T] fills a struct from TOML text. A field maps to the
// TOML key with the same name, and `@[toml: 'key']` maps it to a
// different one. TOML keys often use kebab-case, so `max-size` never
// reaches `max_size` below: add the attribute that connects them.

import toml

struct Limits {
	max_size int @[toml: 'max-size']
	timeout  int
}

struct Config {
	name   string
	limits Limits
}

fn main() {
	text := '
name = "vdrills"

[limits]
max-size = 10
timeout = 5
'
	config := toml.decode[Config](text) or { panic(err) }
	println('${config}')
	assert config.name == 'vdrills'
	assert config.limits.timeout == 5
	assert config.limits.max_size == 10
}
