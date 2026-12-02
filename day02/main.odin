package main
import "base:runtime"
import "core:fmt"
import "core:strings"
import "core:testing"
import "core:time"

INPUT :: #load("input.txt", string)

main :: proc() {
	start := time.tick_now()
	fmt.println("part 1", part1(strings.trim_space(INPUT)))
	fmt.println("Time part 1:", time.tick_since(start))

	start = time.tick_now()
	fmt.println("part 2", part2(strings.trim_space(INPUT)))
	fmt.println("Time part 2:", time.tick_since(start))
}

part1 :: proc(waypoints: string) -> int {
	current_pos := 'r'
	distance := 0
	order := "roygbv"

	for destination in waypoints {
		start := strings.index_rune(order, current_pos)
		end := strings.index_rune(order, destination)

		distance += (end - start) if start < end else (len(order) - start + end)
		current_pos = destination
	}


	return distance
}

part2 :: proc(waypoints: string) -> int {
	b := strings.builder_make()
	defer strings.builder_destroy(&b)

	for item in "rvbgyo" {
		count := strings.count(waypoints, fmt.tprint(item))
		for _ in 0 ..< count do strings.write_rune(&b, item)
	}

	return part1(strings.to_string(b))
}

@(test)
test_part1 :: proc(t: ^testing.T) {
	testing.expect_value(t, part1("obbvb"), 16)
	testing.expect_value(t, part1("roygbv"), 11)
	testing.expect_value(t, part1("vbgyor"), 30)
	testing.expect_value(t, part1("vvvvvv"), 35)
}

@(test)
test_part2 :: proc(t: ^testing.T) {
	testing.expect_value(t, part2("rybryb"), 32)
	testing.expect_value(t, part2("vrvbvg"), 33)
	testing.expect_value(t, part2("groovyyoyo"), 55)
	testing.expect_value(t, part2("roygbvroygbvroygbv"), 103)
}
