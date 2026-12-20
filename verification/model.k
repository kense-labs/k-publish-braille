import std;
import publish_braille from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let inputs: const u8[:][16] = [
        "a", "abc", "Hello", "1", "12", "a 12", "1 2", "z",
        "", "hi!", "a@b", "1+2", "x_y", " ", "ab cd", "99",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true, true, true, true,
        false, false, false, false, false, true, true, true,
    ];
    let wcells: const i64[16] = [
        1, 3, 5, 2, 3, 5, 5, 1,
        0, 0, 0, 0, 0, 1, 5, 3,
    ];
    for i in 0..16 {
        let r = publish_braille::translate_text(inputs[i]);
        let post = if exps[i] { r.rc == 0 && r.cell_count == wcells[i] } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
