import std;
import rpc_sse from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    let body = ":ping\r\nid: 7\r\nevent: update\r\ndata: a\r\ndata: b\r\n\r\ndata:\n\n"; assert(net::write(peer, body) == body.len);
    var data: u8[>..] = []; while data.len < body.len { assert(net::read(c, data, 5) > 0); }
    var e = rpc_sse::Event { .. }; var out: u8[>..] = []; assert(rpc_sse::next_event(data, 0, 3, e, out) && out[..] == "a\nb" && e.kind[..] == "update");
    assert(rpc_sse::next_event(data, e.end, 0, e, out) && e.id[..] == "7" && e.end == body.len);
    assert(!rpc_sse::next_event("data: incomplete\n", 0, 16, e, out));
    print("E2E OK");
}
