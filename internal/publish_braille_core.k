namespace publish_braille_core;

import std;

fn letter_cell(c: u8) -> i64 {
    // Standard 6-dot Braille bitmasks for a..j (1..10), extended cyclically for k..z
    let base: const i64[10] = [1, 3, 9, 25, 17, 11, 27, 19, 10, 26];
    var x = c as i64;
    if x >= 65 && x <= 90 { x = x + 32; }
    let idx = x - 97;
    if idx < 10 { return base[idx]; }
    if idx < 20 { return base[idx - 10] | 4; }
    return base[idx - 20] | 36;
}
