module main

import os
import term

fn main() {
	args := os.args[1..]
	if args.len > 0 && args[0] == 'init' {
		cmd_init(args[1..]) or {
			eprintln(term.red('error: ${err.msg()}'))
			exit(1)
		}
		return
	}
	if args.len > 0 && args[0] in ['help', '--help', '-h'] {
		print_help()
		return
	}
	if args.len > 0 && args[0] in ['version', '--version', '-v'] {
		println('vdrills ${app_version}')
		return
	}
	mut app := new_app() or {
		eprintln(term.red('error: ${err.msg()}'))
		exit(1)
	}
	app.run(args) or {
		eprintln(term.red('error: ${err.msg()}'))
		exit(1)
	}
}
