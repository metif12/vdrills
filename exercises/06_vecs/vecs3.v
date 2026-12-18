// Goal: keep only the even numbers, sorted from small to large.
// `filter` keeps the items for which the condition is true.

fn main() {
	nums := [5, 1, 4, 2]
	mut evens := nums.filter(it % 2 == 1)
	evens.sort()
	assert evens == [2, 4]
	println(evens)
}
// I AM NOT DONE
