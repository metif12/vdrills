module main

import os

fn make_course(tag string) string {
	dir := os.join_path(os.temp_dir(), 'vdrills-test-${tag}-${os.getpid()}')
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

fn test_load_exercises() {
	dir := make_course('load')
	defer {
		os.rmdir_all(dir) or {}
	}
	exercises := load_exercises(dir) or { panic(err) }
	assert exercises.len == 1
	assert exercises[0].name == 'intro1'
	assert exercises[0].mode == 'run'
}

fn test_load_exercises_rejects_duplicate_names() {
	dir := make_course('dup')
	defer {
		os.rmdir_all(dir) or {}
	}
	os.write_file(os.join_path(dir, 'info.json'), '[{"name":"a","path":"00_intro/intro1.v","mode":"run","hint":"h"},{"name":"a","path":"00_intro/intro1.v","mode":"run","hint":"h"}]') or {
		panic(err)
	}
	if _ := load_exercises(dir) {
		assert false, 'expected duplicate names to be rejected'
	}
}

fn test_load_exercises_rejects_missing_file() {
	dir := make_course('missing')
	defer {
		os.rmdir_all(dir) or {}
	}
	os.write_file(os.join_path(dir, 'info.json'),
		'[{"name":"ghost","path":"00_intro/ghost.v","mode":"run","hint":"h"}]') or { panic(err) }
	if _ := load_exercises(dir) {
		assert false, 'expected a missing exercise file to be rejected'
	}
}

fn test_find_exercise_by_prefix() {
	exercises := [
		Exercise{
			name: 'variables1'
			path: '01_variables/variables1.v'
			mode: 'run'
			hint: 'h'
		},
		Exercise{
			name: 'variables2'
			path: '01_variables/variables2.v'
			mode: 'run'
			hint: 'h'
		},
	]
	ex := find_exercise(exercises, 'variables2') or { panic(err) }
	assert ex.name == 'variables2'
	ambiguous := find_exercise(exercises, 'variables') or { Exercise{} }
	assert ambiguous.name == '', 'a shared prefix must be ambiguous'
}

fn test_exercise_content_finds_marker_in_directory() {
	dir := make_course('marker')
	defer {
		os.rmdir_all(dir) or {}
	}
	content := exercise_content(os.join_path(dir, 'exercises', '00_intro'))
	assert content.contains(done_marker)
	assert exercise_track('00_intro/intro1.v') == '00_intro'
}
