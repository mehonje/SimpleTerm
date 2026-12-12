package ansi

import "core:fmt"

clear_screen :: proc() {
	fmt.println("\033[H")
}
