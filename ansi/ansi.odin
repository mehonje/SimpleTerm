package ansi

import "core:fmt"

clear_screen :: proc() {
	fmt.println("\033[2J")
}

set_text_color :: proc(#any_int r: int, #any_int g: int, #any_int b: int) {
	fmt.printf("\033[38;2;%d;%d;%dm", r, g, b)
}

reset_text :: proc() {
	fmt.print("\033[0m")
}
