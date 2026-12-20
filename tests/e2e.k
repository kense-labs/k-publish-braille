import std;
import publish_braille from "..";

fn main() {
    // "a 12" -> 'a'(1) + ' '(1) + num_sign(1) + '1'(1) + '2'(1) = 5 cells
    let r = publish_braille::translate_text("a 12");
    assert(r.ok && r.cell_count == 5 && r.first_cell == 1);

    let bad = publish_braille::translate_text("hi\t!");
    assert(!bad.ok && bad.rc == 2);
    assert(publish_braille::braille_diagnostic(bad.rc) == "unsupported_braille_character");

    let e1 = publish_braille::translate_text("");
    assert(!e1.ok && e1.rc == 1);
    let kz = publish_braille::translate_text("K z");
    assert(kz.ok && kz.cell_count == 3);
    assert(publish_braille::braille_diagnostic(0) == "ok");
    assert(publish_braille::braille_diagnostic(1) == "empty_braille_input");
    print("E2E OK");
}
