module main

import term

// term.can_show_color_on_stdout() follows NO_COLOR, VCOLORS and TERM=dumb,
// so every helper returns the plain string when the user asked for no color.
fn heading(s string) string {
	if !term.can_show_color_on_stdout() {
		return s
	}
	return term.bold(term.blue(s))
}

fn success(s string) string {
	return term.colorize(term.green, s)
}

fn failure(s string) string {
	return term.colorize(term.red, s)
}

fn warning(s string) string {
	return term.colorize(term.yellow, s)
}

fn progress_bar(done int, total int) string {
	width := 24
	filled := if total <= 0 { 0 } else { done * width / total }
	return '[' + '#'.repeat(filled) + '-'.repeat(width - filled) + ']'
}
