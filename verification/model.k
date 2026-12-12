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
    let hex = "0123456789abcdef";
    for i in 256 {
        var source: u8[16] = [0; 16];
        for j in 16 { source[j] = ((i + j) % 256) as u8; }
        var text = str("saved");
        let ok = id_uuid::from_entropy(source, true, text);
        var post = text.len == 36; var pos = 0;
        for j in 16 {
            if j == 4 || j == 6 || j == 8 || j == 10 {
                if pos >= text.len || text[pos] != '-' { post = false; }
                pos += 1;
            }
            let n = (i + j) % 256;
            let top = if j == 6 { 4 } else if j == 8 { 8 + (n / 16) % 4 } else { n / 16 };
            if pos + 1 >= text.len || text[pos] != hex[top] || text[pos + 1] != hex[n % 16] || source[j] != n { post = false; }
            pos += 2;
        }
        law(108 + i, true, ok, post);
    }
    for i in 66 {
        var source: u8[32] = [0; 32];
        var text = str("prior");
        let ok = id_uuid::from_entropy(source[..i % 33], i >= 33, text);
        law(364 + i, i == 49, ok, if i == 49 { text[..] == "00000000-0000-4000-8000-000000000000" } else { text[..] == "prior" });
    }
}
