//! Native performance stubs for FamilyPhotos.
//! Future work: implement Rust pHash/dHash and BK-tree indexing exposed to Python via PyO3.

#[no_mangle]
pub extern "C" fn native_version() -> u32 { 1 }
