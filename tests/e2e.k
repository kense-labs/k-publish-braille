import std;
import publish_braille from "..";

fn main() {
    // "a 12" -> 'a'(1) + ' '(1) + num_sign(1) + '1'(1) + '2'(1) = 5 cells
    let r = publish_braille::translate_text("a 12");
    assert(r.ok && r.cell_count == 5 && r.first_cell == 1);

    let bad = publish_braille::translate_text("hi\t!");
    assert(!bad.ok && bad.rc == 2);
    assert(publish_braille::braille_diagnostic(bad.rc) == "unsupported_braille_character");
    print("E2E OK");
}
