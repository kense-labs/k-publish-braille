namespace publish_braille;

import std;
import .internal.publish_braille_core;

struct BrailleOut {
    ok:         bool = false,
    rc:         i64  = 0,
    cell_count: i64  = 0,
    first_cell: i64  = 0,
}

inline fn braille_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_braille_input"; }
    return "unsupported_braille_character";
}

inline fn translate_text(text: const u8[:]) -> BrailleOut {
    if text.len == 0 {
        return BrailleOut { ok: false, rc: 1, .. };
    }
    var cells:   i64 = 0;
    var first_c: i64 = -1;
    var in_num = false;
    for i in 0..text.len {
        let c = text[i];
        if c == 32 {
            if first_c < 0 { first_c = 0; }
            cells += 1;
            in_num = false;
        } else if (c >= 65 && c <= 90) || (c >= 97 && c <= 122) {
            let mask = publish_braille_core::letter_cell(c);
            if first_c < 0 { first_c = mask; }
            cells += 1;
            in_num = false;
        } else if c >= 48 && c <= 57 {
            if !in_num { cells += 1; in_num = true; }
            if first_c < 0 { first_c = 60; } // numeric sign 0x3C
            cells += 1;
        } else {
            return BrailleOut { ok: false, rc: 2, .. };
        }
    }
    return BrailleOut { ok: true, rc: 0, cell_count: cells, first_cell: first_c };
}
