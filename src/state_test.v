module main

import os

fn test_state_roundtrip() {
	dir := os.join_path(os.temp_dir(), 'vdrills-state-test-${os.getpid()}')
	os.rmdir_all(dir) or {}
	defer {
		os.rmdir_all(dir) or {}
	}
	save_state(dir, State{ done: ['intro1', 'variables1'] }) or { panic(err) }
	state := load_state(dir)
	assert state.done == ['intro1', 'variables1']
	assert state.is_done('intro1')
	assert !state.is_done('nope')
}

fn test_empty_state() {
	dir := os.join_path(os.temp_dir(), 'vdrills-empty-state-test-${os.getpid()}')
	os.rmdir_all(dir) or {}
	state := load_state(dir)
	assert state.done.len == 0
}
