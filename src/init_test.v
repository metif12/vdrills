module main

import os

fn make_source_course() string {
	dir := os.join_path(os.temp_dir(), 'vdrills-init-src-${os.getpid()}')
	os.rmdir_all(dir) or {}
	os.mkdir_all(os.join_path(dir, 'exercises', '00_intro')) or { panic(err) }
	os.write_file(os.join_path(dir, 'exercises', '00_intro', 'intro1.v'),
		'fn main() {\n\tprintln(1)\n}\n// I AM NOT DONE\n') or { panic(err) }
	os.write_file(os.join_path(dir, 'info.json'),
		'[{"name":"intro1","path":"00_intro/intro1.v","mode":"run","hint":"print it"}]') or {
		panic(err)
	}
	return dir
}

fn test_init_copies_the_course() {
	source := make_source_course()
	target := os.join_path(os.temp_dir(), 'vdrills-init-dst-${os.getpid()}')
	os.rmdir_all(target) or {}
	old := os.getwd()
	os.chdir(source) or { panic(err) }
	defer {
		os.chdir(old) or {}
		os.rmdir_all(source) or {}
		os.rmdir_all(target) or {}
	}
	cmd_init([target]) or { panic(err) }
	assert os.exists(os.join_path(target, 'info.json'))
	assert os.exists(os.join_path(target, 'exercises', '00_intro', 'intro1.v'))
	assert os.exists(os.join_path(target, '.vdrills', 'originals', '00_intro', 'intro1.v'))
	assert os.exists(os.join_path(target, '.vdrills', 'state.json'))
}

fn test_init_refuses_to_overwrite_without_force() {
	source := make_source_course()
	target := os.join_path(os.temp_dir(), 'vdrills-init-dst-force-${os.getpid()}')
	os.rmdir_all(target) or {}
	old := os.getwd()
	os.chdir(source) or { panic(err) }
	defer {
		os.chdir(old) or {}
		os.rmdir_all(source) or {}
		os.rmdir_all(target) or {}
	}
	cmd_init([target]) or { panic(err) }
	if _ := cmd_init([target]) {
		assert false, 'expected the second init to be refused'
	}
	cmd_init([target, '--force']) or { panic(err) }
}
