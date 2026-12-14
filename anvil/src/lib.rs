use std::ffi::CStr;
use std::os::raw::{c_char, c_int, c_longlong, c_ulong};

#[unsafe(no_mangle)]
pub extern "C" fn hello_devworld() {
    println!("Hello, /dev/world 2019!");
}

/// Add two signed integers.
/// 
/// On a 64-bit system, arguments are 32 bit and return type is 64 bit.
#[unsafe(no_mangle)]
pub extern "C" fn add_numbers(x: c_int, y: c_int) -> c_longlong {
    x as c_longlong + y as c_longlong
}

/// Take a zero-terminated C string and return its length as a
/// machine-size integer.
#[unsafe(no_mangle)]
pub extern "C" fn string_length(sz_msg: *const c_char) -> c_ulong {
    let slice = unsafe { CStr::from_ptr(sz_msg) };
    slice.to_bytes().len() as c_ulong
}