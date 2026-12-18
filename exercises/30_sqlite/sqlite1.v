// In-memory SQLite: create a table, insert rows and read them back.
// ':memory:' is not a file - the database lives inside the connection
// that opened it.
import db.sqlite

fn main() {
	mut db := sqlite.connect(':memory:')!
	db.execute('CREATE TABLE snacks (name TEXT, price INTEGER)')!
	db.execute("INSERT INTO snacks (name, price) VALUES ('apple', 3)")!
	db.execute("INSERT INTO snacks (name, price) VALUES ('cake', 7)")!
	db.execute("INSERT INTO snacks (name, price) VALUES ('juice', 5)")!

	mut other := sqlite.connect(':memory:')!
	rows := other.execute('SELECT name, price FROM snacks ORDER BY price')!

	assert rows.len == 3
	assert rows[0].vals[0] == 'apple'
	assert rows[2].vals[1] == '7'
	println('read ${rows.len} snacks back')

	db.close()!
	other.close()!
}

// I AM NOT DONE
