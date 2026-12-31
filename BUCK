http_archive(
    name = "source",
    urls = ["https://deb.debian.org/debian/pool/main/liba/libaio/libaio_0.3.113.orig.tar.gz"],
    sha256 = "2c44d1c5fd0d43752287c9ae1eb9c023f04ef848ea8d4aafa46e9aedb678200b",
    strip_prefix = "libaio-0.3.113",
    type = "tar.gz",
    sub_targets = {
        "harness": ["harness/main.c"],
    },
    visibility = ["//tests:"],
)

cxx_genrule(
    name = "build",
    srcs = ["build.sh"],
    cmd = """bash "$SRCDIR/build.sh" "$(location :source)" "$OUT" $(cc) $(ar) $(cppflags) $(cflags)""",
    outs = {
        "headers": ["include"],
        "static": ["lib/libaio.a"],
        "shared": ["lib/libaio.so.1"],
    },
)

prebuilt_cxx_library(
    name = "aio",
    header_dirs = [":build[headers]"],
    static_lib = ":build[static]",
    static_pic_lib = ":build[static]",
    shared_lib = ":build[shared]",
    soname = "libaio.so.1",
    visibility = ["PUBLIC"],
)
