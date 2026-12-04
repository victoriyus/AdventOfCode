package advent

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strings"

main :: proc() {

	data, ok := os.read_entire_file("../input.txt", context.allocator)

	if ok != nil {

		fmt.eprintln("Could not read provided file")
		return

	}
	defer delete(data)

	text := string(data)

	treePlot: [dynamic][dynamic]rune

	row := 0
	col := 0
	rowData: [dynamic]rune

	for line in strings.split_lines_iterator(&text) {

		trimmed := strings.trim_space(line)


		for char in trimmed {

			append(&rowData, char)
			col += 1

		}

		append(&treePlot, rowData)
		rowData = nil
		row += 1


	}

	fmt.println(checkSquares(treePlot))

}

checkSquares :: proc(treePlot: [dynamic][dynamic]rune) -> int {

	totalSquares := 0

	for row in 0 ..< len(treePlot) - 1 {

		for row2 in row + 1 ..< len(treePlot) {

			totalSquares += getPairs(
				getIndexes(treePlot[row]),
				getIndexes(treePlot[row2]),
				row2 - row,
			)

		}


	}

	return totalSquares

}

getPairs :: proc(array1: [dynamic]int, array2: [dynamic]int, rowDistance: int) -> int {

	total := 0

	if len(array1) < 2 || len(array2) < 2 {

		return 0

	}

	for num1 in 0 ..< len(array1) {

		for num2 in num1 + 1 ..< len(array1) {

			// don't allow rectangles
			if array1[num2] - array1[num1] == rowDistance {


				if slice.contains(array2[:], array1[num1]) &&
				   slice.contains(array2[:], array1[num2]) {

					total += 1

				}

			}

		}

	}

	return total

}

getIndexes :: proc(row: [dynamic]rune) -> [dynamic]int {

	indexes: [dynamic]int

	for col in 0 ..< len(row) {

		if row[col] == '#' {

			append(&indexes, col)

		}

	}

	return indexes

}

//Unfinished

/*
rotateSquareRight :: proc(treeSquare: [dynamic][dynamic]rune) {


	bound := 0


	for bound < int(math.ceil_f32(f32(len(treeSquare)) / 2)) {

		slice1 := treeSquare[bound][1 + bound:len(treeSquare[0]) - bound]

		slice2 := getColumn(treeSquare, len(treeSquare[0]) - bound)[1 +
		bound:len(treeSquare[0]) -
		bound]

		slice3 := treeSquare[len(treeSquare) - bound][bound:len(treeSquare[0]) - bound - 1]

		slice4 := getColumn(treeSquare, bound)[bound:len(treeSquare[0]) - bound - 1]


	}

}

getColumn :: proc(treeSquare: [dynamic][dynamic]rune, col: int) -> [dynamic]rune {

	column: [dynamic]rune

	for i in 0 ..< len(treeSquare) {

		column[i] = treeSquare[i][col]

	}

	return column

}
*/
