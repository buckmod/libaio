# buckmod/libaio

Use `libaio//:aio` for Linux native asynchronous I/O. The upstream
Makefile builds both link variants and applies the ELF symbol version map.
The tests use Linux AIO contexts and check their lifetime across fork.
Run them on a kernel that allows native AIO syscalls.

## Use the port

In a Linux Buckmod workspace, add the package from the Registry and use `libaio//:aio`
in the consumer's `deps`. Include `<libaio.h>` from application code.

```sh
./buckmod add buckmod/libaio@0.3.113.1 --yes
```

The port pins the [upstream archive](https://deb.debian.org/debian/pool/main/liba/libaio/libaio_0.3.113.orig.tar.gz) by SHA-256.
The final version component in `0.3.113.1` identifies the port revision.

## Verify

Install DotSlash and the compiler under `/usr/bin`. The consumer script
creates a separate workspace and checks both static and shared link styles.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler=$compiler
    tests/consumer.sh "$compiler"
done
```
