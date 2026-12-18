module main

import os

struct RunResult {
	output    string
	exit_code int
}

// run_exercise compiles and runs an exercise with the same V compiler that
// built vdrills, capturing its merged output and exit code.
fn run_exercise(root string, ex Exercise) RunResult {
	path := os.join_path(root, 'exercises', ex.path)
	res := os.exec([@VEXE, ex.mode, path])
	return RunResult{
		output:    res.output
		exit_code: res.exit_code
	}
}
