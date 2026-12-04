package advent

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {

	data, ok := os.read_entire_file("../input.txt", context.allocator)
	nums := make(map[int]int)
	defer delete(nums)

	if ok != nil {

		fmt.eprintln("Could not read provided file")
		return

	}
	defer delete(data)

	text := string(data)

	for line in strings.split_lines_iterator(&text) {

		trimmed := strings.trim_space(line)
		n, parsed := strconv.parse_int(line)

		if parsed {

			nums[n] += 1

		} else {

			fmt.println("Couldn't parse line: ", line)

		}

	}

	fmt.println(calculate_lowest_modes_product(nums))

}

calculate_lowest_modes_product :: proc(nums_map: map[int]int) -> int {

	modes: [3][2]int
	count := 0

	for key, value in nums_map {

		modes[count] = {key, value}
		count += 1

		if count == 3 do break

	}

	for key, value in nums_map {

		if value < modes[0][1] {

			modes[2] = modes[1]
			modes[1] = modes[0]
			modes[0] = {key, value}

		} else if value < modes[1][1] {

			modes[2] = modes[1]
			modes[1] = {key, value}

		} else if value < modes[2][1] {

			modes[2] = {key, value}

		}
	}

	return modes[0][0] * modes[1][0] * modes[2][0]

}
