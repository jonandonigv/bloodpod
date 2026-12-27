// macOS status item for bloodpod, linked into the same process as pkg/ui's AppKit shell.
// Blood owns the status text and actions; this shim only creates the NSStatusItem/menu and
// records the latest menu click for the UI loop to pick up.
#import <AppKit/AppKit.h>
#include <stdint.h>
#include <stddef.h>

// Action codes consumed by tray.blood / main.blood.
static const int32_t TRAY_ACTION_NONE = 0;
static const int32_t TRAY_ACTION_SHOW = 1;
static const int32_t TRAY_ACTION_QUIT = 2;

@interface BloodpodTrayTarget : NSObject
@end

static NSStatusItem *g_item = nil;
static NSMenuItem *g_header = nil;
static BloodpodTrayTarget *g_target = nil;
static int32_t g_action = TRAY_ACTION_NONE;

static void set_action(int32_t action) {
    g_action = action;
}

@implementation BloodpodTrayTarget
- (void)actShow:(id)sender { (void)sender; set_action(TRAY_ACTION_SHOW); }
- (void)actQuit:(id)sender { (void)sender; set_action(TRAY_ACTION_QUIT); }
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
    g_item.button.toolTip = @"bloodpod";
    g_item.button.accessibilityLabel = @"bloodpod";

    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"bloodpod"];
    g_header = [[NSMenuItem alloc] initWithTitle:@"bloodpod" action:nil keyEquivalent:@""];
    g_header.enabled = NO;
    [menu addItem:g_header];
    [menu addItem:[NSMenuItem separatorItem]];

    NSMenuItem *show = [[NSMenuItem alloc] initWithTitle:@"Show bloodpod" action:@selector(actShow:) keyEquivalent:@""];
    show.target = g_target;
    [menu addItem:show];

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
    NSString *text = ns_from_bytes(bytes, len);
    if (g_header) g_header.title = text;
    if (g_item) {
        g_item.button.toolTip = text;
        g_item.button.accessibilityLabel = text;
    }
}

int32_t bloodpod_tray_take_action(void) {
    int32_t action = g_action;
    g_action = TRAY_ACTION_NONE;
    return action;
}

void bloodpod_tray_destroy(void) {
    if (g_item) {
        [[NSStatusBar systemStatusBar] removeStatusItem:g_item];
        g_item = nil;
    }
    g_header = nil;
    g_target = nil;
    g_action = TRAY_ACTION_NONE;
}
