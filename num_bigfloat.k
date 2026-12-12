namespace num_bigfloat;
import std;
// Decimal floating point. Coefficient has exactly precision significant digits except for zero.
struct Info { exponent: i64 = 0, precision: i64 = 0, inexact: bool = false }
fn bigfloat_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid literal"; } if rc == 2 { return "precision out of range"; } if rc == 3 { return "exponent out of range"; } return "inexact"; }
fn round_to(src: const u8[:], precision: i64, exact: bool, out: u8[>..]&, info: Info&) -> i64 {
    if precision < 1 || precision > 1000000 { return 2; }
    if src.len == 0 { return 1; } let negative = src[0] == 45; var pos = if negative || src[0] == 43 { 1 } else { 0 };
    var dot = false; var count = 0; var before = 0; var zeros = 0; var digits = str(""); var sticky = false;
    while pos < src.len {
        let c = src[pos]; if c == 69 || c == 101 { break; } pos += 1;
        if c == 46 && !dot { dot = true; continue; }
        if c < 48 || c > 57 { return 1; }
        count += 1; if !dot { before += 1; }
        if digits.len == 0 && c == 48 { zeros += 1; continue; }
        if digits.len <= precision { digits.push(c); } else if c != 48 { sticky = true; }
    }
    if count == 0 { return 1; }
    var exp = 0;
    if pos < src.len {
        pos += 1; let minus = pos < src.len && src[pos] == 45;
        if minus || (pos < src.len && src[pos] == 43) { pos += 1; }
        if pos == src.len { return 1; }
        while pos < src.len {
            let c = src[pos]; if c < 48 || c > 57 { return 1; } exp = exp * 10 + (c - 48); if exp > 1000000000 { return 3; } pos += 1;
        }
        if minus { exp = -exp; }
    }
    if digits.len == 0 { out.append("0e0"); info.exponent = 0; info.precision = precision; info.inexact = false; return 0; }
    exp += before - zeros - 1;
    var lost = false;
    if digits.len > precision {
        let guard_digit = digits[precision]; digits.pop(); lost = guard_digit != 48 || sticky;
        if lost && exact { return 4; }
        if guard_digit > 53 || (guard_digit == 53 && (sticky || digits[precision - 1] % 2 == 1)) {
            var i = precision; while i > 0 && digits[i - 1] == 57 { digits[i - 1] = 48; i -= 1; }
            if i == 0 { digits[0] = 49; exp += 1; } else { digits[i - 1] += 1; }
        }
    }
    if exp < -999999 || exp > 999999 { return 3; }
    while digits.len < precision { digits.push(48); }
    if negative { out.push(45); } out.push(digits[0]);
    if precision > 1 { out.push(46); out.append(digits[1..]); } format(out, "e", exp);
    info.exponent = exp; info.precision = precision; info.inexact = lost; return 0;
}
