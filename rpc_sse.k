namespace rpc_sse;

import std;

struct Event { kind: u8[..63] = "message", id: u8[..127] = "", end: i64 = 0 }
inline fn next_event(s: const u8[:], at: i64, limit: i64, e: Event&, out: u8[>..]&) -> bool {
    if at < 0 || at >= s.len { return false; }
    var pos = at; var tmp = Event { .. }; tmp.id = e.id; var data = str(""); var seen = false;
    while pos < s.len {
        let raw, tail, ok = split_once(s[pos..], '\n'); if !ok { return false; }
        pos += raw.len + 1; let line = if ends_with(raw, "\r") { raw[..raw.len - 1] } else { raw };
        if line.len == 0 { if !seen { tmp.kind = "message"; continue; } tmp.end = pos; e = tmp; out.append(data); return true; }
        let name, rest, found = split_once(line, ':'); let value = if starts_with(rest, " ") { rest[1..] } else { rest };
        if name == "data" { if seen { data.push(10); } data.append(value); seen = true; if data.len > limit { return false; } }
        if name == "event" && value.len > 0 { if value.len > 63 { return false; } tmp.kind = value; }
        if name == "id" && !contains(value, 0) { if value.len > 127 { return false; } tmp.id = value; }
    }
    return false;
}
