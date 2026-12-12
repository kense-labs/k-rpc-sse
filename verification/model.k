import std;
import rpc_sse from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { let n = i % 16; let text = str("data: ", "abcdefghijklmnop"[..n], if i < 128 { "\n\n" } else { "\n" });
        var e = rpc_sse::Event { .. }; var out: u8[>..] = []; let ok = rpc_sse::next_event(text, 0, i / 16 % 8, e, out);
        law(i, i < 128 && n <= i / 16, ok, if ok { out.len == n && e.end == text.len } else { e.end == 0 && out.len == 0 }); }
}
