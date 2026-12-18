module main

import os
import time
import x.json2

// smoke builds the vdrills CLI and walks through the real user flow in a
// throwaway course: init, list, hint, run a failing exercise, solve it, run it
// again, reset it.
//
// Run from the repository root: v run tools/smoke.v

struct Exercise {
	name string
	path string
	mode string
	hint string
}

struct CmdResult {
	output    string
	exit_code int
}

struct SmokeState {
	done []string
}

fn main() {
	root := os.dir(@DIR)
	work := os.join_path(os.temp_dir(), 'vdrills-smoke-${os.getpid()}')
	os.rmdir_all(work) or {}
	defer {
		os.rmdir_all(work) or {}
	}
	os.mkdir_all(work) or { panic(err) }
	exe := os.join_path(work, if os.user_os() == 'windows' { 'vdrills.exe' } else { 'vdrills' })
	build := os.exec([@VEXE, '-o', exe, os.join_path(root, 'src')])
	check(build.exit_code == 0, 'build failed:\n${build.output}')

	course := os.join_path(work, 'course')
	init := run(exe, ['init', course], root)
	check(init.exit_code == 0, 'init failed: ${init.output}')

	exercises := load_exercises(course)
	check(exercises.len > 0, 'no exercises')
	first := exercises[0]

	list := run(exe, ['list'], course)
	check(list.exit_code == 0, 'list failed: ${list.output}')

	hint := run(exe, ['hint', first.name], course)
	check(hint.exit_code == 0 && hint.output.contains(first.hint), 'hint failed: ${hint.output}')

	before := run(exe, ['run', first.name], course)
	check(before.exit_code != 0, 'the unsolved exercise `${first.name}` unexpectedly passed')

	solve(root, course, first)
	after := run(exe, ['run', first.name], course)
	check(after.exit_code == 0, 'the solved exercise `${first.name}` failed: ${after.output}')
	check(after.output.contains('completed'), 'missing completion message: ${after.output}')

	reset := run(exe, ['reset', first.name], course)
	check(reset.exit_code == 0, 'reset failed: ${reset.output}')
	again := run(exe, ['run', first.name], course)
	check(again.exit_code != 0, 'reset did not restore the exercise')

	watch(root, exe, course, first)

	println('smoke test passed: init, list, hint, run (fail), solve, run (pass), reset, watch')
}

// watch starts `vdrills watch`, solves the exercise on disk, and waits for the
// watcher to record it in the progress state. The output is a pipe we never
// read, so the state file is the observable result.
fn watch(root string, exe string, course string, ex Exercise) {
	mut p := os.new_process(exe)
	p.set_args(['watch', ex.name])
	p.set_work_folder(course)
	p.set_redirect_stdio()
	p.run()
	time.sleep(1 * time.second)
	solve(root, course, ex)
	mut completed := false
	for _ in 0 .. 40 {
		time.sleep(250 * time.millisecond)
		if ex.name in load_state(course).done {
			completed = true
			break
		}
	}
	p.signal_kill()
	p.wait()
	p.close()
	check(completed, 'watch did not complete `${ex.name}` after the file changed')
}

fn load_state(course string) SmokeState {
	path := os.join_path(course, '.vdrills', 'state.json')
	if !os.exists(path) {
		return SmokeState{}
	}
	raw := os.read_file(path) or { return SmokeState{} }
	return json2.decode[SmokeState](raw) or { SmokeState{} }
}

fn check(ok bool, message string) {
	if !ok {
		eprintln('smoke test failed: ${message}')
		exit(1)
	}
}

fn run(exe string, args []string, dir string) CmdResult {
	old := os.getwd()
	os.chdir(dir) or { panic(err) }
	defer {
		os.chdir(old) or {}
	}
	mut cmd_args := [exe]
	cmd_args << args
	res := os.exec(cmd_args)
	return CmdResult{
		output:    res.output
		exit_code: res.exit_code
	}
}

fn load_exercises(course string) []Exercise {
	raw := os.read_file(os.join_path(course, 'info.json')) or { panic(err) }
	return json2.decode[[]Exercise](raw) or { panic(err) }
}

fn solve(root string, course string, ex Exercise) {
	src := os.join_path(root, 'solutions', ex.path)
	dst := os.join_path(course, 'exercises', ex.path)
	if os.is_dir(src) {
		os.cp_all(src, dst, true) or { panic(err) }
	} else {
		os.cp(src, dst) or { panic(err) }
	}
}
