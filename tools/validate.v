module main

import os
import x.json2

// validate ensures the course is honest:
// - every shipped exercise FAILS as given
// - every solution PASSES and carries no "I AM NOT DONE" marker
// - metadata, hints and solutions all exist
//
// Run from the repository root: v run tools/validate.v

const done_marker = '// I AM NOT DONE'

struct Exercise {
	name string
	path string
	mode string
	hint string
}

struct Outcome {
	name          string
	before_fail   bool
	before_marker bool
	after_pass    bool
	note          string
}

fn main() {
	root := os.dir(@DIR)
	mut failures := []string{}
	exercises := load_exercises(root) or {
		eprintln('cannot load exercises: ${err.msg()}')
		exit(1)
	}
	mut outcomes := []Outcome{}
	for ex in exercises {
		outcome := validate_exercise(root, ex) or {
			Outcome{
				name: ex.name
				note: err.msg()
			}
		}
		outcomes << outcome
		if !outcome.before_fail || !outcome.before_marker || !outcome.after_pass {
			failures << outcome.name
		}
	}
	for o in outcomes {
		before := if o.before_fail { 'fails as given' } else { 'PASSES AS GIVEN (!)' }
		marker := if o.before_marker { 'has marker' } else { 'NO MARKER (!)' }
		after := if o.after_pass { 'solution passes' } else { 'SOLUTION FAILS (!)' }
		status := if o.before_fail && o.before_marker && o.after_pass { 'ok  ' } else { 'BAD ' }
		extra := if o.note != '' { ' - ${o.note}' } else { '' }
		println('${status} ${o.name} (${before}, ${marker}, ${after})${extra}')
	}
	println('')
	println('${exercises.len} exercises checked, ${failures.len} bad')
	if failures.len > 0 {
		eprintln('bad exercises: ${failures.join(', ')}')
		exit(1)
	}
}

fn load_exercises(root string) ![]Exercise {
	raw := os.read_file(os.join_path(root, 'info.json'))!
	mut exercises := json2.decode[[]Exercise](raw)!
	mut seen := map[string]bool{}
	for ex in exercises {
		if ex.name in seen {
			return error('duplicate exercise name `${ex.name}`')
		}
		seen[ex.name] = true
		if ex.mode !in ['run', 'test'] {
			return error('exercise `${ex.name}` has invalid mode `${ex.mode}`')
		}
		if ex.hint.trim_space() == '' {
			return error('exercise `${ex.name}` has no hint')
		}
		if !os.exists(os.join_path(root, 'exercises', ex.path)) {
			return error('exercise `${ex.name}` is missing `${ex.path}`')
		}
		if !os.exists(os.join_path(root, 'solutions', ex.path)) {
			return error('exercise `${ex.name}` has no solution at `${ex.path}`')
		}
	}
	return exercises
}

fn validate_exercise(root string, ex Exercise) !Outcome {
	tmp := os.join_path(os.temp_dir(), 'vdrills-validate-${ex.name}-${os.getpid()}')
	os.rmdir_all(tmp) or {}
	defer {
		os.rmdir_all(tmp) or {}
	}
	work := os.join_path(tmp, 'exercises', ex.path)
	os.mkdir_all(os.dir(work))!
	copy_tree(os.join_path(root, 'exercises', ex.path), work)!
	target := work
	before := os.exec([@VEXE, ex.mode, target])
	before_fail := before.exit_code != 0
	before_marker := has_marker(work)
	solution := os.join_path(root, 'solutions', ex.path)
	copy_tree(solution, work)!
	after := os.exec([@VEXE, ex.mode, target])
	after_pass := after.exit_code == 0 && !has_marker(work)
	mut note := ''
	if !before_fail {
		note = 'the exercise already succeeds before the learner does anything'
	} else if !before_marker {
		note = 'the exercise is missing the I AM NOT DONE marker'
	} else if !after_pass {
		note = 'solution exit code ${after.exit_code}'
		if after.exit_code == 0 && has_marker(work) {
			note = 'solution still contains the I AM NOT DONE marker'
		} else {
			trimmed := after.output.trim_space()
			if trimmed != '' {
				mut first_line := trimmed.split('\n')[0]
				if first_line.len > 160 {
					first_line = first_line[..160] + '...'
				}
				note += ': ' + first_line
			}
		}
	}
	return Outcome{
		name:          ex.name
		before_fail:   before_fail
		before_marker: before_marker
		after_pass:    after_pass
		note:          note
	}
}

fn copy_tree(src string, dst string) ! {
	if os.is_dir(src) {
		os.cp_all(src, dst, true)!
	} else {
		os.mkdir_all(os.dir(dst))!
		os.cp(src, dst)!
	}
}

fn has_marker(path string) bool {
	mut files := []string{}
	if os.is_dir(path) {
		collect(path, mut files)
	} else {
		files << path
	}
	for f in files {
		content := os.read_file(f) or { continue }
		if content.contains(done_marker) {
			return true
		}
	}
	return false
}

fn collect(dir string, mut files []string) {
	entries := os.ls(dir) or { return }
	for entry in entries {
		p := os.join_path(dir, entry)
		if os.is_dir(p) {
			collect(p, mut files)
		} else if p.ends_with('.v') {
			files << p
		}
	}
}
