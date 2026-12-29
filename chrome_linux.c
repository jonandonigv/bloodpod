// Linux X11/Wayland surfaces are server-decorated, so their content area already excludes window
// chrome. Report unsupported so the Blood shell keeps zero inset.
#include <stddef.h>
#include <stdint.h>

int32_t bloodpod_chrome_content_rect(float *out, size_t len) {
    (void)out;
    (void)len;
    return 0;
}
