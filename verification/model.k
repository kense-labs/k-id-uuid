import std;
import id_uuid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 108 { let j = i % 36; let original = "00000000-0000-0000-0000-000000000000"; var s = str(original); s[j] = "f-g"[i / 36];
        var b: u8[16] = [99; 16]; let ok = id_uuid::parse_uuid(s, b); var text: u8[>..] = []; id_uuid::render(b, text);
        let expected = if original[j] == '-' { i / 36 == 1 } else { i < 36 };
        law(i, expected, ok, if ok { text[..] == s[..] } else { text[..] == "63636363-6363-6363-6363-636363636363" }); }
}
