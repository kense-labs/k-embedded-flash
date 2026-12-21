namespace embedded_flash;

import std;
import .internal.embedded_flash_core;

struct FlashBank {
    pages:     i64    = 4,
    page_size: i64    = 64,
    word_size: i64    = 4,
    erased:    i64[8] = [1, 1, 1, 1, 0, 0, 0, 0],
    committed: i64[8] = [0; 8],
}

struct WriteStatus {
    ok:              bool = false,
    rc:              i64  = 0,
    committed_bytes: i64  = 0,
}

inline fn flash_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid flash page or unaligned write size"; }
    if rc == 2 { return "flash page must be erased before programming"; }
    return "power loss aborted flash write; page uncommitted";
}

inline fn write_page(f: FlashBank&, page: i64, bytes: i64, power_fail: bool) -> WriteStatus {
    if page < 0 || page >= f.pages || !embedded_flash_core::aligned_write(bytes, f.word_size, f.page_size) {
        return WriteStatus { ok: false, rc: 1, committed_bytes: 0 };
    }
    if f.erased[page] == 0 {
        return WriteStatus { ok: false, rc: 2, committed_bytes: 0 };
    }
    f.erased[page] = 0;
    if power_fail {
        f.committed[page] = 0;
        return WriteStatus { ok: false, rc: 3, committed_bytes: 0 };
    }
    f.committed[page] = bytes;
    return WriteStatus { ok: true, rc: 0, committed_bytes: bytes };
}
