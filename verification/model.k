import std;
import vcs_commit from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ht in 0..2 {
        for ha in 0..2 {
            for np in 0..3 {
                for hm in 0..2 {
                    var buf: u8[>..] = [];
                    if ht == 1 { buf.append("tree abc\n"); }
                    for _ in 0..np { buf.append("parent p\n"); }
                    if ha == 1 { buf.append("author a\n"); }
                    if hm == 1 { buf.append("\ninit"); } else { buf.append("\n"); }
                    let exp = ht == 1 && ha == 1 && hm == 1;
                    let r = vcs_commit::read_commit(buf[..]);
                    let post = if exp { r.rc == 0 && r.parent_count == np && r.msg_len == 4 } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
