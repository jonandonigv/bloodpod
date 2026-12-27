// Throwaway prototype shim: an AppKit NSStatusItem created from a Blood package via C FFI.
// It is linked into the same process as pkg/ui's shell, which already owns NSApplication.
#import <AppKit/AppKit.h>
#include <stdint.h>
#include <stddef.h>

@interface BloodpodTrayTarget : NSObject
@end

@implementation BloodpodTrayTarget
- (void)onShow:(id)sender { (void)sender; }
@end

static NSStatusItem *g_item = nil;
static NSMenuItem *g_header = nil;
static BloodpodTrayTarget *g_target = nil;
static int32_t g_action = 0;

// Actions are polled by Blood; the shim only records the latest click.
static void set_action(int32_t a) { g_action = a; }

@interface BloodpodTrayTarget (Actions)
- (void)actShow:(id)sender;
- (void)actHide:(id)sender;
- (void)actQuit:(id)sender;
@end

@implementation BloodpodTrayTarget (Actions)
- (void)actShow:(id)sender { (void)sender; set_action(1); }
- (void)actHide:(id)sender { (void)sender; set_action(2); }
- (void)actQuit:(id)sender { (void)sender; set_action(3); }
@end

static NSString *ns_from_bytes(const uint8_t *bytes, size_t len) {
    if (!bytes || len == 0) return @"";
    return [[NSString alloc] initWithBytes:bytes length:len encoding:NSUTF8StringEncoding] ?: @"";
}

int32_t bloodpod_tray_init(void) {
    if (g_item) return 1;
    if (!NSApp) return 0;
    g_target = [[BloodpodTrayTarget alloc] init];
    g_item = [[NSStatusBar systemStatusBar] statusItemWithLength:NSVariableStatusItemLength];
    if (!g_item) return 0;
    g_item.button.title = @"○";
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"bloodpod"];
    g_header = [[NSMenuItem alloc] initWithTitle:@"bloodpod" action:nil keyEquivalent:@""];
    g_header.enabled = NO;
    [menu addItem:g_header];
    [menu addItem:[NSMenuItem separatorItem]];
    NSMenuItem *show = [[NSMenuItem alloc] initWithTitle:@"Show bloodpod" action:@selector(actShow:) keyEquivalent:@""];
    show.target = g_target;
    [menu addItem:show];
    NSMenuItem *hide = [[NSMenuItem alloc] initWithTitle:@"Hide bloodpod" action:@selector(actHide:) keyEquivalent:@""];
    hide.target = g_target;
    [menu addItem:hide];
    [menu addItem:[NSMenuItem separatorItem]];
    NSMenuItem *quit = [[NSMenuItem alloc] initWithTitle:@"Quit bloodpod" action:@selector(actQuit:) keyEquivalent:@""];
    quit.target = g_target;
    [menu addItem:quit];
    g_item.menu = menu;
    return 1;
}

void bloodpod_tray_set_title(const uint8_t *bytes, size_t len) {
    if (!g_item) return;
    g_item.button.title = ns_from_bytes(bytes, len);
}

void bloodpod_tray_set_header(const uint8_t *bytes, size_t len) {
    if (!g_header) return;
    g_header.title = ns_from_bytes(bytes, len);
}

int32_t bloodpod_tray_take_action(void) {
    int32_t a = g_action;
    g_action = 0;
    return a;
}

void bloodpod_tray_destroy(void) {
    if (g_item) {
        [[NSStatusBar systemStatusBar] removeStatusItem:g_item];
        g_item = nil;
    }
    g_header = nil;
    g_target = nil;
    g_action = 0;
}
