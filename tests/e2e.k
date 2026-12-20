import std;
import vcs_commit from "..";

fn main() {
    let raw = "tree 1111\nparent 2222\nparent 3333\nauthor Roy\n\nmerge branch";
    let c = vcs_commit::read_commit(raw);
    assert(c.ok && c.parent_count == 2 && c.msg_len == 12);

    let bad = vcs_commit::read_commit("tree 1111\n\nno author");
    assert(!bad.ok && bad.rc == 1);
    assert(vcs_commit::commit_diagnostic(bad.rc) == "missing_required_commit_header");
    assert(vcs_commit::commit_diagnostic(2) == "empty_commit_message");
    assert(vcs_commit::commit_diagnostic(99) == "unknown_error");
    let e2 = vcs_commit::read_commit("tree 1111\nauthor Roy\n\n   ");
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
