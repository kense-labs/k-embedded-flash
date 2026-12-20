import std;
import embedded_flash from "..";

fn main() {
    var f = embedded_flash::FlashBank { .. };
    let r = embedded_flash::write_page(f, 0, 16, false);
    assert(r.ok && r.committed_bytes == 16 && f.erased[0] == 0 && f.committed[0] == 16);

    let re = embedded_flash::write_page(f, 0, 16, false);
    assert(!re.ok && re.rc == 2);
    assert(embedded_flash::flash_diagnostic(re.rc) == "flash page must be erased before programming");

    let pf = embedded_flash::write_page(f, 1, 16, true);
    assert(!pf.ok && pf.rc == 3 && f.committed[1] == 0);
    assert(embedded_flash::flash_diagnostic(99) == "power loss aborted flash write; page uncommitted");
    let e1 = embedded_flash::write_page(f, -1, 16, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
