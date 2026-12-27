// Linux tray stub: helps the app build without a status item until a StatusNotifierItem
// backend is added. All calls are no-ops and `bloodpod_tray_init` reports unavailable.
#include <stdint.h>
#include <stddef.h>

int32_t bloodpod_tray_init(void) { return 0; }
void bloodpod_tray_set_title(const uint8_t *bytes, size_t len) { (void)bytes; (void)len; }
void bloodpod_tray_set_header(const uint8_t *bytes, size_t len) { (void)bytes; (void)len; }
int32_t bloodpod_tray_take_action(void) { return 0; }
void bloodpod_tray_destroy(void) {}
