module main

import os
import term

const app_version = '0.1.0'

struct App {
	root      string
	exercises []Exercise
mut:
	state State
}

fn new_app() !App {
	root := os.getwd()
	exercises := load_exercises(root)!
	state := load_state(root)
	return App{
		root:      root
		exercises: exercises
		state:     state
	}
}

fn (mut app App) run(args []string) !int {
	if args.len == 0 {
		app.cmd_welcome()!
		return 0
	}
	cmd := args[0]
	rest := args[1..]
	match cmd {
		'run' { return app.cmd_run(rest)! }
		'watch' { app.cmd_watch(rest)! }
		'hint' { app.cmd_hint(rest)! }
		'list' { app.cmd_list()! }
		'verify' { return app.cmd_verify()! }
		'reset' { app.cmd_reset(rest)! }
		else { return error('unknown command `${cmd}`. Run `vdrills help`.') }
	}
	return 0
}

fn (app App) next_exercise() ?Exercise {
	for ex in app.exercises {
		if !app.state.is_done(ex.name) {
			return ex
		}
	}
	return none
}

fn (app App) resolve(args []string) !Exercise {
	if args.len > 0 {
		return find_exercise(app.exercises, args[0])!
	}
	if ex := app.next_exercise() {
		return ex
	}
	return error('all exercises are completed')
}

fn (app App) print_progress() {
	total := app.exercises.len
	done := app.exercises.filter(app.state.is_done(it.name)).len
	percent := if total == 0 { 0 } else { done * 100 / total }
	println('${progress_bar(done, total)} ${done}/${total} (${percent}%)')
}

fn (app App) cmd_welcome() ! {
	println(heading('vdrills') + ' - learn V by fixing small programs')
	println('')
	app.print_progress()
	if next := app.next_exercise() {
		println('\nNext exercise: ' + term.bold(next.name))
		println('Start it with `vdrills run`, or `vdrills watch` to check on every save.')
	} else {
		println('\n' + success('All exercises completed. Congratulations!'))
	}
}

// check runs one exercise and records it as done when it passes.
fn (mut app App) check(ex Exercise) bool {
	ex_path := os.join_path(app.root, 'exercises', ex.path)
	res := run_exercise(app.root, ex)
	if res.exit_code != 0 {
		output := res.output.trim_space()
		if output != '' {
			println(output)
		} else {
			println(failure('the program exited with code ${res.exit_code}'))
		}
		println('')
		println(failure('exercise `${ex.name}` failed'))
		println('Get a hint with: vdrills hint ${ex.name}')
		return false
	}
	if exercise_content(ex_path).contains(done_marker) {
		println(warning('It works, but you still need to remove the `// I AM NOT DONE` marker.'))
		return false
	}
	if !app.state.is_done(ex.name) {
		app.state.done << ex.name
		save_state(app.root, app.state) or {
			eprintln(warning('could not save progress: ${err.msg()}'))
		}
	}
	println(success('exercise `${ex.name}` completed!'))
	app.print_progress()
	if next := app.next_exercise() {
		println('Next: `${next.name}`')
	} else {
		println(success('All exercises completed. Congratulations!'))
	}
	return true
}

fn (mut app App) cmd_run(args []string) !int {
	ex := app.resolve(args)!
	println('Checking `${ex.name}`...\n')
	if !app.check(ex) {
		return 1
	}
	return 0
}

fn (app App) cmd_hint(args []string) ! {
	ex := app.resolve(args)!
	println(heading('Hint for `${ex.name}`'))
	println(ex.hint)
}

fn (app App) cmd_list() ! {
	mut track := ''
	for ex in app.exercises {
		t := exercise_track(ex.path)
		if t != track {
			track = t
			println('\n' + heading(track))
		}
		mark := if app.state.is_done(ex.name) { success('[x]') } else { '[ ]' }
		println('  ${mark} ${ex.name}')
	}
}

fn (mut app App) cmd_verify() !int {
	mut remaining := []Exercise{}
	for ex in app.exercises {
		if !app.state.is_done(ex.name) {
			remaining << ex
		}
	}
	if remaining.len == 0 {
		println('Nothing to verify - all exercises are completed.')
		return 0
	}
	mut passed := 0
	mut failed := []string{}
	for ex in remaining {
		println('\n' + heading('Checking `${ex.name}`'))
		if app.check(ex) {
			passed++
		} else {
			failed << ex.name
		}
	}
	println('\n${passed}/${remaining.len} remaining exercises passed.')
	if failed.len > 0 {
		println(failure('${failed.len} exercise(s) still failing: ${failed.join(', ')}'))
		return 1
	}
	return 0
}

fn (mut app App) cmd_reset(args []string) ! {
	originals := os.join_path(app.root, '.vdrills', 'originals')
	if !os.exists(originals) {
		return error('no originals found. Run `vdrills init` in this directory first.')
	}
	if args.len > 0 {
		ex := find_exercise(app.exercises, args[0])!
		restore_exercise(app.root, originals, ex)
		app.state.done = app.state.done.filter(it != ex.name)
		save_state(app.root, app.state)!
		println('Reset `${ex.name}`.')
		return
	}
	for ex in app.exercises {
		restore_exercise(app.root, originals, ex)
	}
	app.state.done = []
	save_state(app.root, app.state)!
	println('Reset all exercises.')
}

fn find_course_source() !string {
	cwd := os.getwd()
	if os.exists(os.join_path(cwd, 'info.json')) && os.exists(os.join_path(cwd, 'exercises')) {
		return cwd
	}
	checkout := os.dir(@DIR)
	if os.exists(os.join_path(checkout, 'info.json')) && os.exists(os.join_path(checkout, 'exercises')) {
		return checkout
	}
	return error('could not find the course files. Run `vdrills init` from a vdrills checkout.')
}

fn cmd_init(args []string) ! {
	mut force := false
	mut target := '.'
	for arg in args {
		if arg == '--force' {
			force = true
		} else {
			target = arg
		}
	}
	source := find_course_source()!
	abs_target := os.abs_path(target)
	if os.abs_path(source) == abs_target {
		return error('cannot initialize a course inside the vdrills source checkout')
	}
	info_dst := os.join_path(abs_target, 'info.json')
	if os.exists(info_dst) {
		if !force {
			return error('`${abs_target}` already contains a vdrills course (use --force to overwrite it)')
		}
		os.rmdir_all(os.join_path(abs_target, 'exercises')) or {}
		os.rmdir_all(os.join_path(abs_target, '.vdrills')) or {}
		os.rm(info_dst) or {}
	}
	os.mkdir_all(abs_target)!
	os.cp(os.join_path(source, 'info.json'), info_dst)!
	os.cp_all(os.join_path(source, 'exercises'), os.join_path(abs_target, 'exercises'), true)!
	originals_dir := os.join_path(abs_target, '.vdrills', 'originals')
	os.mkdir_all(originals_dir)!
	os.cp_all(os.join_path(source, 'exercises'), originals_dir, true)!
	save_state(abs_target, State{})!
	println('Initialized vdrills in `${abs_target}`')
	println('Next: move there and run `vdrills run`.')
}

fn print_help() {
	println('vdrills ${app_version} - learn V by fixing small programs')
	println('')
	println('Usage:')
	println('  vdrills                  show progress and the next exercise')
	println('  vdrills run [exercise]   check the next (or named) exercise')
	println('  vdrills watch [exercise] re-check automatically when the file changes')
	println('  vdrills hint [exercise]  show a hint')
	println('  vdrills list             list all exercises')
	println('  vdrills verify           check every remaining exercise')
	println('  vdrills reset [exercise] restore the original exercise file(s)')
	println('  vdrills init [dir]       copy the course into a directory')
	println('  vdrills help             show this help')
	println('  vdrills version          show the version')
}
