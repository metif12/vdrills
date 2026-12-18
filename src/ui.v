module main

import term

fn heading(s string) string {
	return term.bold(term.blue(s))
}

fn success(s string) string {
	return term.green(s)
}

fn failure(s string) string {
	return term.red(s)
}

fn warning(s string) string {
	return term.yellow(s)
}

fn progress_bar(done int, total int) string {
	width := 24
	filled := if total <= 0 { 0 } else { done * width / total }
	return '[' + '#'.repeat(filled) + '-'.repeat(width - filled) + ']'
}
