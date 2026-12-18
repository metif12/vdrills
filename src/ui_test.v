module main

import os

fn test_heading_is_plain_without_color_support() {
	old_no_color := os.getenv('NO_COLOR')
	old_vcolors := os.getenv('VCOLORS')
	os.setenv('NO_COLOR', '1', true)
	os.unsetenv('VCOLORS')
	defer {
		os.setenv('NO_COLOR', old_no_color, true)
		os.setenv('VCOLORS', old_vcolors, true)
	}
	plain := heading('hello')
	assert !plain.contains('\x1b'), 'heading leaked an escape sequence: ${plain}'
	assert success('ok') == 'ok'
	assert failure('bad') == 'bad'
	assert warning('warn') == 'warn'
}

fn test_progress_bar() {
	assert progress_bar(0, 10) == '[------------------------]'
	assert progress_bar(10, 10) == '[########################]'
	assert progress_bar(5, 10) == '[############------------]'
	assert progress_bar(0, 0) == '[------------------------]'
}
