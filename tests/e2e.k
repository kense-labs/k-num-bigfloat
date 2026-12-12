import std;
import num_bigfloat from "..";
fn main() {
    var info = num_bigfloat::Info { .. }; var out = str("");
    assert(num_bigfloat::round_to("-9.9995e+99", 4, false, out, info) == 0 && out[..] == "-1.000e100" && info.inexact);
    assert(num_bigfloat::bigfloat_diagnostic(num_bigfloat::round_to("9.99e999999", 2, false, out, info)) == "exponent out of range" && info.exponent == 100);
    for s in ["", "+", ".", "5e-", "2..3", "e10", "1x"] { assert(num_bigfloat::round_to(s, 4, false, out, info) == 1 && out[..] == "-1.000e100"); }
    assert(num_bigfloat::round_to("1.25", 2, true, out, info) == 4 && info.exponent == 100);
    assert(num_bigfloat::round_to("1", 0, false, out, info) == 2 && num_bigfloat::round_to("1", 1000001, false, out, info) == 2 && info.exponent == 100);
    var b = str(""); assert(num_bigfloat::round_to(".000000000000000000001", 64, true, b, info) == 0 && info.exponent == -21 && !info.inexact && b.len == 69);
    var huge = str("1."); for i in 4096 { huge.push(48); } huge.append("51"); var large = str("");
    assert(num_bigfloat::round_to(huge, 4097, false, large, info) == 0 && large[4097] == 49 && info.inexact);
    var replay = str(""); assert(num_bigfloat::round_to("-9.9995e+99", 4, false, replay, info) == 0 && replay[..] == out[..]); print("E2E OK");
}
