import std;
import digest_crc from "..";

fn main() {
    assert(digest_crc::checksum("") == 0 && digest_crc::checksum("abc") == 0x352441c2);
    assert(digest_crc::update(digest_crc::checksum("1234"), "56789") == 0xcbf43926);
    assert(digest_crc::verify("123456789", 0xcbf43926));
    assert(digest_crc::checksum("12345678") == digest_crc::update(digest_crc::checksum("1234"), "5678"));
    print("E2E OK");
}
