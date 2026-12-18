// toml.parse_text reads a TOML document into a Doc. Keys inside a
// [table] are reached through a dotted path, so the port lives at
// `server.port`, not at `port`. Fix the lookup below.

import toml

const config = '
title = "vdrills"

[server]
host = "localhost"
port = 8080
'

fn main() {
	doc := toml.parse_text(config) or { panic(err) }
	title := doc.value('title').string()
	host := doc.value('server.host').string()
	port := doc.value('port').int()
	println('${title}: ${host}:${port}')
	assert title == 'vdrills'
	assert host == 'localhost'
	assert port == 8080
}

// I AM NOT DONE
