unsafe extern "C" {
    unsafe fn hello_c();
}

fn main() {
    unsafe {
        hello_c();
    }
}
