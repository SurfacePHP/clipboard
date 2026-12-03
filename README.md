# SurfacePHP Clipboard

MIT-licensed, optional Android clipboard text plugin.

```sh
composer require surfacephp/clipboard
```

```php
use Surface\Clipboard\Clipboard;

$copy = Clipboard::writeText('Hello');
// In a separate Paste button handler:
Clipboard::readText()->then(function (?string $text) {
    // Update the application with the pasted text.
});
```

Call these methods only in response to explicit user actions, such as Copy
and Paste buttons. Each returns a `Surface\NativeRequest`; use `then()` for
completion, or `poll()` and `result()` without blocking the UI. Successful writes return
`true`; successful reads return a string or `null` when Android exposes no
plain text. Android restricts clipboard access to eligible focused apps;
unfocused or rejected operations fail, and Android may return no clip when
access is restricted. This plugin never polls the system clipboard, coerces
URI content, or reads in the background.

Android API 33+ is supported through `ClipboardManager` without additional
permissions. The Composer metadata enables native source packaging. Desktop
and Apple platforms are currently unsupported.
