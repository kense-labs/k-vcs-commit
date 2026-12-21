namespace vcs_commit;

import std;
import .internal.vcs_commit_core;

struct CommitObj {
    ok:           bool = false,
    rc:           i64  = 0,
    parent_count: i64  = 0,
    msg_len:      i64  = 0,
}

inline fn commit_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_required_commit_header"; }
    if rc == 2 { return "empty_commit_message"; }
    return "unknown_error";
}

inline fn read_commit(raw: const u8[:]) -> CommitObj {
    var pos: i64 = 0;
    var has_tree = false;
    var has_author = false;
    var parents: i64 = 0;
    var in_msg = false;
    var msg_bytes: i64 = 0;
    while pos <= raw.len {
        var end = pos;
        while end < raw.len && raw[end] != 10 { end += 1; }
        let line = raw[pos..end];
        if !in_msg {
            if line.len == 0 {
                in_msg = true;
            } else if vcs_commit_core::is_header_prefix(line, "tree ") {
                has_tree = true;
            } else if vcs_commit_core::is_header_prefix(line, "parent ") {
                parents += 1;
            } else if vcs_commit_core::is_header_prefix(line, "author ") {
                has_author = true;
            }
        } else {
            msg_bytes += trim(line).len;
        }
        if end >= raw.len { break; }
        pos = end + 1;
    }
    if !has_tree || !has_author {
        return CommitObj { ok: false, rc: 1, .. };
    }
    if !in_msg || msg_bytes == 0 {
        return CommitObj { ok: false, rc: 2, .. };
    }
    return CommitObj { ok: true, rc: 0, parent_count: parents, msg_len: msg_bytes };
}
