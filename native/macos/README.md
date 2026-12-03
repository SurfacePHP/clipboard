Build on macOS 11+ with Xcode Command Line Tools:

    bash build.sh /absolute/path/libsurface_plugin_clipboard.dylib

`SURFACE_MACOS_ARCH=arm64` or `x86_64` selects a target architecture.
The dylib implements the synchronous v1 `surface_plugin_*` ABI. Both operations
require the AppKit main thread and should be invoked by explicit user actions.
