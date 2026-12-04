package advent

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {


	COLOURS := make(map[rune]int)
	defer delete(COLOURS)

	COLOURS['r'] = 0
	COLOURS['o'] = 1
	COLOURS['y'] = 2
	COLOURS['g'] = 3
	COLOURS['b'] = 4
	COLOURS['v'] = 5

	data, ok := os.read_entire_file("../input.txt", context.allocator)

	if ok != nil {

		fmt.eprintln("Could not read provided file")
		return

	}
	defer delete(data)

	text := string(data)

	occurrences := make(map[rune]int)
	defer delete(occurrences)

	current := 'r'
	total := 0
	diff := 0

	for line in strings.split_lines_iterator(&text) {

		trimmed := strings.trim_space(line)

		for char in trimmed {

			occurrences[char] += 1

		}

		sorted: string = parse_occurrences(occurrences)

		for char in sorted {

			if char == current {

				total += 6

			} else {

				diff = COLOURS[char] - COLOURS[current]

				total += diff > 0 ? diff : 6 + diff

			}

			current = char

		}

		fmt.println("Total: ", total)
		total = 0
		current = 'r'
		occurrences = nil


	}

}

parse_occurrences :: proc(occurrences: map[rune]int) -> string {

	order: [6]rune = {'r', 'v', 'b', 'g', 'y', 'o'}

	return_string := strings.builder_make()

	for char in order {

		for i in 0 ..< occurrences[char] {

			strings.write_rune(&return_string, char)

		}

	}

	return strings.to_string(return_string)

}
