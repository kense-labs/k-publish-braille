namespace publish_braille_core;

import std;

let BRAILLE_LUT: i64[32] = [
    1, 3, 9, 25, 17, 11, 27, 19, 10, 26,
    5, 7, 13, 29, 21, 15, 31, 23, 14, 30,
    37, 39, 45, 61, 53, 47, 0, 0, 0, 0, 0, 0,
];

inline fn letter_cell(c: u8) -> i64 {
    var x = c as i64;
    if x >= 65 && x <= 90 { x = x + 32; }
    return BRAILLE_LUT[(x - 97) & 31];
}
