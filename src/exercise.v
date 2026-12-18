module main

import os
import x.json2

// Exercises are marked as unfinished with this line, like rustlings does.
// A learner removes it once the exercise works.
const done_marker = '// I AM NOT DONE'

struct Exercise {
	name string
	path string
	mode string
	hint string
}

fn load_exercises(root string) ![]Exercise {
	info_path := os.join_path(root, 'info.json')
	if !os.exists(info_path) {
		return error('no info.json found in `${root}`. Run `vdrills init` first.')
	}
	raw := os.read_file(info_path)!
	mut exercises := json2.decode[[]Exercise](raw)!
	if exercises.len == 0 {
		return error('info.json contains no exercises')
	}
	mut seen := map[string]bool{}
	for ex in exercises {
		if ex.name.trim_space() == '' {
			return error('info.json contains an exercise with an empty name')
		}
		if ex.name in seen {
			return error('duplicate exercise name `${ex.name}`')
		}
		seen[ex.name] = true
		if ex.mode !in ['run', 'test'] {
			return error('exercise `${ex.name}` has invalid mode `${ex.mode}` (expected "run" or "test")')
		}
		if ex.hint.trim_space() == '' {
			return error('exercise `${ex.name}` has no hint')
		}
		if !os.exists(os.join_path(root, 'exercises', ex.path)) {
			return error('exercise `${ex.name}` is missing its file: `${ex.path}`')
		}
	}
	return exercises
}

fn find_exercise(exercises []Exercise, query string) !Exercise {
	for ex in exercises {
		if ex.name == query {
			return ex
		}
	}
	matches := exercises.filter(it.name.starts_with(query))
	if matches.len == 1 {
		return matches[0]
	}
	if matches.len == 0 {
		return error('no exercise named `${query}`')
	}
	names := matches.map(it.name).join(', ')
	return error('`${query}` is ambiguous: ${names}')
}

fn exercise_track(path string) string {
	parts := path.replace('\\', '/').split('/')
	if parts.len > 0 {
		return parts[0]
	}
	return path
}

// exercise_content concatenates every .v file of an exercise, so a marker or a
// change inside a multi-file exercise is still detected.
fn exercise_content(path string) string {
	mut files := []string{}
	if os.is_dir(path) {
		collect_v_files(path, mut files)
	} else {
		files << path
	}
	files.sort()
	mut content := ''
	for f in files {
		content += os.read_file(f) or { '' }
	}
	return content
}

fn collect_v_files(dir string, mut files []string) {
	entries := os.ls(dir) or { return }
	for entry in entries {
		p := os.join_path(dir, entry)
		if os.is_dir(p) {
			collect_v_files(p, mut files)
		} else if p.ends_with('.v') {
			files << p
		}
	}
}

fn restore_exercise(root string, originals string, ex Exercise) {
	src := os.join_path(originals, ex.path)
	if !os.exists(src) {
		return
	}
	dst := os.join_path(root, 'exercises', ex.path)
	if os.is_dir(src) {
		os.cp_all(src, dst, true) or { return }
	} else {
		os.mkdir_all(os.dir(dst)) or { return }
		os.cp(src, dst) or { return }
	}
}
