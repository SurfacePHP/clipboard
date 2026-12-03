#import "SurfaceApplePlugin.h"

SURFACE_APPLE_PLUGIN(clipboard, ^(NSString *op, NSDictionary *args, SurfaceCompletion done) {
#if TARGET_OS_IOS
    if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
        done(nil, @"Clipboard requires an active application");
    } else if ([op isEqualToString:@"readText"]) {
        done(UIPasteboard.generalPasteboard.string, nil);
    } else if ([op isEqualToString:@"writeText"] && [args[@"text"] isKindOfClass:NSString.class]) {
        UIPasteboard.generalPasteboard.string = args[@"text"];
        done(@YES, nil);
    } else {
        done(nil, @"Invalid clipboard operation");
    }
#else
    done(nil, @"Clipboard is unavailable on tvOS");
#endif
})
