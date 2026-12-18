module main

import os
import x.json2

struct State {
mut:
	done []string
}

fn (s State) is_done(name string) bool {
	return name in s.done
}

fn state_dir(root string) string {
	return os.join_path(root, '.vdrills')
}

fn state_path(root string) string {
	return os.join_path(root, '.vdrills', 'state.json')
}

fn load_state(root string) State {
	path := state_path(root)
	if !os.exists(path) {
		return State{}
	}
	raw := os.read_file(path) or { return State{} }
	state := json2.decode[State](raw) or { return State{} }
	return state
}

fn save_state(root string, state State) ! {
	os.mkdir_all(state_dir(root))!
	os.write_file(state_path(root), json2.encode(state))!
}
