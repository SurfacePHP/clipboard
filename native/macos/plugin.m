#import <AppKit/AppKit.h>
#define PLUGIN_ID "clipboard"
#include "abi.h"

static NSDictionary *dispatch(NSString *operation, NSDictionary *payload) {
    if (!NSThread.isMainThread) return failure(@"Clipboard requires the app main thread.");
    NSPasteboard *board = NSPasteboard.generalPasteboard;
    if ([operation isEqualToString:@"readText"]) {
        return success([board stringForType:NSPasteboardTypeString]);
    }
    if ([operation isEqualToString:@"writeText"]) {
        NSString *value = text(payload, @"text");
        if (!value) return failure(@"Invalid clipboard text.");
        [board clearContents];
        return success(@([board setString:value forType:NSPasteboardTypeString]));
    }
    return failure(@"Unknown clipboard operation.");
}
