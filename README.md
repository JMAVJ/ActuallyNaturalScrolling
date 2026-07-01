# ActuallyNaturalScrolling

Fixes macOS scroll direction for physical mice while keeping natural scrolling enabled for trackpads.

macOS "Natural Scrolling" inverts scroll direction for **all** input devices. This is great for trackpads (content follows your finger) but feels wrong on a physical mouse wheel where you expect the page to move in the direction you scroll the wheel.

This tool intercepts only physical mouse scroll wheel events and inverts them back. Trackpad scrolling is left untouched.

> [!IMPORTANT]
> Magic Mouse is not yet tested but *should* work. Since the Magic Mouse may send continuous scroll events (like a trackpad), it should be unaffected and keep natural scrolling.

> [!IMPORTANT]
> **Accessibility** permission must be granted in System Settings → Privacy & Security → Accessibility
