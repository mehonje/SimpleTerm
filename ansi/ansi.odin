package ansi

import "core:fmt"

clear_screen :: proc() {
	fmt.print("\033[2J")
}

reset_cursor_position :: proc() {
	fmt.print("\033[H")
}

set_text_color :: proc(#any_int r: int, #any_int g: int, #any_int b: int) {
	fmt.printf("\033[38;2;%d;%d;%dm", r, g, b)
}

reset_text :: proc() {
	fmt.print("\033[0m")
}

underline :: proc() {
	fmt.print("\033[4m")
}

no_underline :: proc() {
	fmt.print("\033[4:0m")
}

single_underline :: proc() {
	fmt.print("\033[4:1m")
}

double_underline :: proc() {
	fmt.print("\033[4:2m")
}

curly_underline :: proc() {
	fmt.print("\033[4:3m")
}

dotted_underline :: proc() {
	fmt.print("\033[4:4m")
}

dashed_underline :: proc() {
	fmt.print("\033[4:5m")
}
