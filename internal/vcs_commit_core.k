namespace vcs_commit_core;

import std;

inline fn is_header_prefix(line: const u8[:], pref: const u8[:]) -> bool {
    return starts_with(line, pref) && line.len > pref.len;
}
