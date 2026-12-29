// Reports the AppKit window's unobscured content rect to the Blood shell. The window uses
// fullSizeContentView with a transparent titlebar, so contentLayoutRect/safeAreaRect are the only
// authoritative source for the titlebar, traffic-light, toolbar, and notch clearance.
#import <AppKit/AppKit.h>
#include <stddef.h>
#include <stdint.h>

static bool bloodpod_chrome_candidate(NSWindow *win) {
    if (!win || win.isSheet || !win.contentView) return false;
    NSWindowStyleMask mask = win.styleMask;
    return (mask & NSWindowStyleMaskTitled) != 0
        && (mask & NSWindowStyleMaskFullSizeContentView) != 0;
}

static NSWindow *bloodpod_chrome_window(void) {
    if (!NSApp) return nil;
    NSWindow *main = NSApp.mainWindow;
    if (bloodpod_chrome_candidate(main)) return main;
    NSWindow *key = NSApp.keyWindow;
    if (bloodpod_chrome_candidate(key)) return key;
    for (NSWindow *win in NSApp.windows) {
        if (bloodpod_chrome_candidate(win)) return win;
    }
    return nil;
}

int32_t bloodpod_chrome_content_rect(float *out, size_t len) {
    if (!out || len < 4u) return 0;
    @autoreleasepool {
        NSWindow *win = bloodpod_chrome_window();
        if (!win) return 0;
        NSView *cv = win.contentView;
        if (!cv) return 0;
        NSRect bounds = cv.bounds;
        if (!(bounds.size.width > 0.0 && bounds.size.height > 0.0)) return 0;
        NSRect content = [cv convertRect:win.contentLayoutRect fromView:nil];
        if (content.size.width <= 0.0 || content.size.height <= 0.0) return 0;
        NSRect safe = content;
        if (@available(macOS 11.0, *)) {
            NSRect view_safe = cv.safeAreaRect;
            if (view_safe.size.width > 0.0 && view_safe.size.height > 0.0) {
                safe = NSIntersectionRect(content, view_safe);
            }
        }
        if (safe.size.width <= 0.0 || safe.size.height <= 0.0) return 0;
        double x = safe.origin.x - bounds.origin.x;
        double top = cv.isFlipped
            ? safe.origin.y - bounds.origin.y
            : NSMaxY(bounds) - NSMaxY(safe);
        out[0] = (float)x;
        out[1] = (float)top;
        out[2] = (float)safe.size.width;
        out[3] = (float)safe.size.height;
        return 1;
    }
}
