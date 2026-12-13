package keys

import "core:bytes"
import "core:fmt"
import "core:strconv"

Modifiers :: struct {
	shift:     bool,
	alt:       bool,
	ctrl:      bool,
	super:     bool,
	hyper:     bool,
	meta:      bool,
	caps_lock: bool,
	num_lock:  bool,
}

Type :: enum {
	PRESS,
	REPEAT,
	RELEASE,
}

Key_Event :: struct {
	key:       Key,
	rune:      rune,
	modifiers: Modifiers,
	type:      Type,
}

Key :: enum {
	NIL,
	A,
	B,
	C,
	D,
	E,
	F,
	G,
	H,
	I,
	J,
	K,
	L,
	M,
	N,
	O,
	P,
	Q,
	R,
	S,
	T,
	U,
	V,
	W,
	X,
	Y,
	Z,
	BACKSPACE,
	TAB,
	TILDE,
	BACKTICK,
	EXCLAMATION,
	AT,
	HASHTAG,
	DOLLAR_SIGN,
	PERCENT,
	CARET,
	AND,
	STAR,
	LEFT_PARENTHESIS,
	RIGHT_PARENTHESIS,
	UNDERSCORE,
	DASH,
	PLUS,
	EQUALS,
	LEFT_CURLY_BRACE,
	RIGHT_CURLY_BRACE,
	LEFT_BRACKET,
	RIGHT_BRACKET,
	PIPE,
	BACKSLASH,
	COLON,
	SEMICOLON,
	DOUBLE_QUOTE,
	SINGLE_QUOTE,
	COMMA,
	PERIOD,
	LEFT_ANGLE_BRACKET,
	RIGHT_ANGLE_BRACKET,
	QUESTION_MARK,
	FORWARD_SLASH,
	SPACE,
	ONE,
	TWO,
	THREE,
	FOUR,
	FIVE,
	SIX,
	SEVEN,
	EIGHT,
	NINE,
	ZERO,
}

when ODIN_OS == .Linux {
	parse_key_linux :: proc(buf: []u8, report_releases := false) -> (Key_Event, bool) {
		if len(buf) < 3 || buf[0] != 0x1b || buf[1] != 0x5b || buf[len(buf) - 1] != 0x75 { 	// verify key event identifiers exist
			return {}, false
		}

		buf := buf[2:len(buf) - 1] // cut out key event identifiers

		split_terms := bytes.split(buf, {';'}) // split key event at ';'
		defer delete(split_terms)

		// modifiers are... modifier keys (ctrl, shift, alt, etc.)
		modifiers: Modifiers
		type: Type
		{
			split_modifer_value := bytes.split(split_terms[1], {':'}) // split modifier value at ':'
			defer delete(split_modifer_value)

			modifier_value, ok := strconv.parse_int(string(split_modifer_value[0])) // first element is modifer value, second is event type
			if !ok {
				return {}, false
			}

			modifier_value -= 1 // modifer is a bitmask, plus 1

			if (modifier_value & (1 << 0)) != 0 { 	// if first bit it 1, shift is pressed
				modifiers.shift = true
			}
			if (modifier_value & (1 << 1)) != 0 { 	// if first bit it 1, alt is pressed
				modifiers.alt = true
			}
			if (modifier_value & (1 << 2)) != 0 { 	// if third bit it 1, ctrl is ressed
				modifiers.ctrl = true
			}
			if (modifier_value & (1 << 3)) != 0 { 	// if the four... you get the idea
				modifiers.super = true
			}
			if (modifier_value & (1 << 4)) != 0 {
				modifiers.hyper = true
			}
			if (modifier_value & (1 << 5)) != 0 {
				modifiers.meta = true
			}
			if (modifier_value & (1 << 6)) != 0 {
				modifiers.caps_lock = true
			}
			if (modifier_value & (1 << 7)) != 0 {
				modifiers.num_lock = true
			}

			// optional event type, 1 for press, 2 for hold, 3 for release
			if len(split_modifer_value) > 1 { 	// could not exist, make sure to check if it does
				event_type: int
				event_type, ok = strconv.parse_int(string(split_modifer_value[1])) // second element is event type
				if !ok {
					return {}, false
				}

				if !report_releases && event_type == 3 { 	// if user doesn't want key ups and one occurs, return nothing
					return {}, false
				}

				event_type -= 1 // type is 1-3, enum is 0-2

				type = Type(event_type)
			}
		}

		// key code is the pressed key, in byte form
		key_pressed: Key
		rune_pressed: rune
		{
			split_key_code := bytes.split(split_terms[0], {':'}) // split key code at ':'
			defer delete(split_key_code)

			key_code, ok := strconv.parse_int(string(split_key_code[0])) // first element is the key code, second is shifted key, third is code point
			if !ok {
				return {}, false
			}

			rune_pressed = rune(key_code)

			key_pressed = int_to_key(key_code, modifiers.shift)
		}

		return Key_Event {
				key = key_pressed,
				rune = rune_pressed,
				modifiers = modifiers,
				type = type,
			},
			true
	}
}

int_to_key :: proc(val: int, shift_pressed: bool) -> Key {
	switch val {
	case 65:
		return .A
	case 66:
		return .B
	case 67:
		return .C
	case 68:
		return .D
	case 69:
		return .E
	case 70:
		return .F
	case 71:
		return .G
	case 72:
		return .H
	case 73:
		return .I
	case 74:
		return .J
	case 75:
		return .K
	case 76:
		return .L
	case 77:
		return .M
	case 78:
		return .N
	case 79:
		return .O
	case 80:
		return .P
	case 81:
		return .Q
	case 82:
		return .R
	case 83:
		return .S
	case 84:
		return .T
	case 85:
		return .U
	case 86:
		return .V
	case 87:
		return .W
	case 88:
		return .X
	case 89:
		return .Y
	case 90:
		return .Z
	case 97:
		return .A
	case 98:
		return .B
	case 99:
		return .C
	case 100:
		return .D
	case 101:
		return .E
	case 102:
		return .F
	case 103:
		return .G
	case 104:
		return .H
	case 105:
		return .I
	case 106:
		return .J
	case 107:
		return .K
	case 108:
		return .L
	case 109:
		return .M
	case 110:
		return .N
	case 111:
		return .O
	case 112:
		return .P
	case 113:
		return .Q
	case 114:
		return .R
	case 115:
		return .S
	case 116:
		return .T
	case 117:
		return .U
	case 118:
		return .V
	case 119:
		return .W
	case 120:
		return .X
	case 121:
		return .Y
	case 122:
		return .Z

	}

	if shift_pressed {
		switch val {
		case 127:
			return .BACKSPACE
		case 9:
			return .TAB
		case 96:
			return .TILDE
		case 49:
			return .EXCLAMATION
		case 50:
			return .AT
		case 51:
			return .HASHTAG
		case 52:
			return .DOLLAR_SIGN
		case 53:
			return .PERCENT
		case 54:
			return .CARET
		case 55:
			return .AND
		case 56:
			return .STAR
		case 57:
			return .LEFT_PARENTHESIS
		case 48:
			return .RIGHT_PARENTHESIS
		case 45:
			return .UNDERSCORE
		case 61:
			return .PLUS
		case 91:
			return .LEFT_CURLY_BRACE
		case 93:
			return .RIGHT_CURLY_BRACE
		case 92:
			return .PIPE
		case 59:
			return .COLON
		case 39:
			return .DOUBLE_QUOTE
		case 44:
			return .LEFT_ANGLE_BRACKET
		case 46:
			return .RIGHT_ANGLE_BRACKET
		case 47:
			return .QUESTION_MARK
		case 32:
			return .SPACE
		}
	} else {
		switch val {
		case 127:
			return .BACKSPACE
		case 9:
			return .TAB
		case 96:
			return .BACKTICK
		case 49:
			return .ONE
		case 50:
			return .TWO
		case 51:
			return .THREE
		case 52:
			return .FOUR
		case 53:
			return .FIVE
		case 54:
			return .SIX
		case 55:
			return .SEVEN
		case 56:
			return .EIGHT
		case 57:
			return .NINE
		case 48:
			return .ZERO
		case 45:
			return .DASH
		case 61:
			return .EQUALS
		case 91:
			return .LEFT_BRACKET
		case 93:
			return .RIGHT_BRACKET
		case 92:
			return .BACKSLASH
		case 59:
			return .SEMICOLON
		case 39:
			return .SINGLE_QUOTE
		case 44:
			return .COMMA
		case 46:
			return .PERIOD
		case 47:
			return .FORWARD_SLASH
		case 32:
			return .SPACE
		}
	}

	return .NIL
}
