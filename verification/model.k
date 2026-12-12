import std;
import digest_crc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 82 { var s = str("123456789"); if i >= 10 { let k = i - 10; s[k / 8] ^= (1 << (k % 8)) as u8; }
        let j = i % 10; let actual = digest_crc::update(digest_crc::checksum(s[..j]), s[j..]);
        law(i, i < 10, digest_crc::verify(s, 0xcbf43926), actual == digest_crc::checksum(s)); }
}
