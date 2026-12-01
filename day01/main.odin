package main
import "core:fmt"
import "core:os"
import "core:testing"
import "core:math"
import "core:strconv"
import "core:slice"
import "core:strings"

INPUT :: #load("input.txt", string)

main :: proc() {

    fmt.println("part 1", part1(parse_input(INPUT)))
    fmt.println("part 2", part2(parse_input(INPUT)))
}

part1 :: proc(entries: []slice.Map_Entry(string, int)) -> int {
	slice.sort_by(entries, proc(a,b: slice.Map_Entry(string, int)) -> bool {
		return a.value > b.value
	})

	top := slice.mapper(entries[:3], proc(e: slice.Map_Entry(string, int)) -> int {
		n, _ := strconv.parse_int(e.key)

		return n
	})

    return math.prod(top)
}

part2 :: proc(entries: []slice.Map_Entry(string, int)) -> int {
	slice.sort_by(entries, proc(a,b: slice.Map_Entry(string, int)) -> bool {
		return b.value > a.value
	})

	bottom := slice.mapper(entries[:3], proc(e: slice.Map_Entry(string, int)) -> int {
		n, r := strconv.parse_int(e.key)
		return n
	})

    return math.prod(bottom)
}

parse_input :: proc(input: string) -> []slice.Map_Entry(string, int) {
	numbers := strings.split_lines(strings.trim_space(input), context.temp_allocator)

	id_numbers :=make(map[string]int, context.temp_allocator)

	for n in numbers {
		id_numbers[n] += 1
	}

	entries, _ := slice.map_entries(id_numbers, context.temp_allocator)

	return entries
}

@(test)
test_part1 :: proc(t: ^testing.T) {
	data := #load("example.txt", string)
	testing.expect_value(t, part1(parse_input(data)), 186276)
}

@(test)
test_part2 :: proc(t: ^testing.T) {
	data := #load("example.txt", string)
	testing.expect_value(t, part2(parse_input(data)), 193050)
}
