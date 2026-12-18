module main

import os
import time

fn (mut app App) cmd_watch(args []string) ! {
	mut ex := app.resolve(args)!
	mut ex_path := os.join_path(app.root, 'exercises', ex.path)
	mut last := exercise_content(ex_path)
	println('Watching `${ex.name}` - save the file to check it, press Ctrl+C to stop.')
	for {
		time.sleep(250 * time.millisecond)
		cur := exercise_content(ex_path)
		if cur == last {
			continue
		}
		last = cur
		println('\n' + heading('Checking `${ex.name}`...'))
		if app.check(ex) {
			if next := app.next_exercise() {
				ex = next
				ex_path = os.join_path(app.root, 'exercises', ex.path)
				last = exercise_content(ex_path)
				println('\nWatching `${ex.name}`...')
			} else {
				return
			}
		}
	}
}
