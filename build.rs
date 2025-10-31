fn main() {
    println!("cargo::rerun-if-changed=src/hello.c");
    let mut build = cc::Build::new();
    println!("cargo:warning={:?}", build.get_compiler().to_command());
    build.file("src/hello.c").compile("hello");
}
