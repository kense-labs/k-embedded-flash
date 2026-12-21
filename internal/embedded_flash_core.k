namespace embedded_flash_core;

import std;

inline fn aligned_write(bytes: i64, word: i64, page_size: i64) -> bool {
    return bytes > 0 && bytes <= page_size && (bytes % word) == 0;
}
