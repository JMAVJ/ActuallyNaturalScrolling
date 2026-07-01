import CoreGraphics
import Foundation

@main
struct ActuallyNaturalScrolling {
    static func main() {
        let eventMask = (1 << CGEventType.scrollWheel.rawValue)

        guard
            let eventTap = CGEvent.tapCreate(
                tap: .cghidEventTap,
                place: .headInsertEventTap,
                options: .defaultTap,
                eventsOfInterest: CGEventMask(eventMask),
                callback: eventCallback,
                userInfo: nil
            )
        else {
            print("Error: Failed to create event tap. Did you grant Accessibility permissions?")
            exit(1)
        }

        let runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, eventTap, 0)
        CFRunLoopAddSource(CFRunLoopGetCurrent(), runLoopSource, .commonModes)
        CGEvent.tapEnable(tap: eventTap, enable: true)

        CFRunLoopRun()
    }
}

func eventCallback(
    proxy: CGEventTapProxy,
    type: CGEventType,
    event: CGEvent,
    refcon: UnsafeMutableRawPointer?
) -> Unmanaged<CGEvent>? {
    if type == .scrollWheel && isPhysicalScrollWheel(event) {
        // All three must be flipped since they represent different levels of precision.
        event.setIntegerValueField(
            .scrollWheelEventDeltaAxis1,
            value: -event.getIntegerValueField(.scrollWheelEventDeltaAxis1)
        )
        event.setIntegerValueField(
            .scrollWheelEventPointDeltaAxis1,
            value: -event.getIntegerValueField(.scrollWheelEventPointDeltaAxis1))

        // NOTE scrollWheelEventFixedPtDeltaAxis1 isn't being inverted.
        // It shouldn't cause any problems for normal scroll wheels.
    }

    return Unmanaged.passRetained(event)
}

/// Returns true if the scrollWheel event was fired from a physical scroll
/// wheel instead of a touch device like a trackpad or magic mouse.
func isPhysicalScrollWheel(_ event: CGEvent) -> Bool {
    guard event.type == .scrollWheel else {
        return false
    }

    return event.getIntegerValueField(.scrollWheelEventIsContinuous) == 0
}
