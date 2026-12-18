// Update one row, then aggregate: SUM and COUNT come back as text in
// `row.vals`, so use .int() before comparing them with numbers.
import db.sqlite

fn main() {
	mut db := sqlite.connect(':memory:')!
	db.execute('CREATE TABLE orders (item TEXT, qty INTEGER)')!
	db.execute("INSERT INTO orders (item, qty) VALUES ('pen', 2)")!
	db.execute("INSERT INTO orders (item, qty) VALUES ('book', 1)")!
	db.execute("INSERT INTO orders (item, qty) VALUES ('pen', 3)")!

	// Only the book order should change.
	db.execute("UPDATE orders SET qty = 10 WHERE item = 'book'")!

	totals := db.execute('SELECT item, SUM(qty) AS total FROM orders GROUP BY item ORDER BY item')!
	assert totals.len == 2
	assert totals[0].vals[0] == 'book'
	assert totals[0].vals[1].int() == 10
	assert totals[1].vals[0] == 'pen'
	assert totals[1].vals[1].int() == 5
	println('book: ${totals[0].vals[1]}, pen: ${totals[1].vals[1]}')

	db.close()!
}
