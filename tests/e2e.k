import std;
import id_uuid from "..";

fn main() {
    var a: u8[16]  = [0; 16]; assert(id_uuid::parse_uuid("550E8400-E29B-41D4-A716-446655440000", a));
    var b: u8[>..] = []; assert(id_uuid::render(a, b) && b[..] == "550e8400-e29b-41d4-a716-446655440000");
    var x: u8[16]  = [255; 16]; assert(id_uuid::v4(x) && x[6] == 79 && x[8] == 191 && !id_uuid::v4(x[..15]));
    print("E2E OK");
}
