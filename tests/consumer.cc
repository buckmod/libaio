#include <libaio.h>

int main() {
  io_context_t ctx = nullptr;
  if (io_setup(8, &ctx) != 0) return 1;
  return io_destroy(ctx) != 0;
}
