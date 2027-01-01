import Foundation

/// Shadows Foundation's `<=` and `>=` in the app and the command line tool. The SDK back-deploys them from macOS 27.2:
/// the compiler calls the system's copy when the OS says it is 27.2, but early 27.2 betas lack it (crash at address 0).
nonisolated extension Date {
    static func <= (lhs: Date, rhs: Date) -> Bool {
        lhs.timeIntervalSinceReferenceDate <= rhs.timeIntervalSinceReferenceDate
    }

    static func >= (lhs: Date, rhs: Date) -> Bool {
        lhs.timeIntervalSinceReferenceDate >= rhs.timeIntervalSinceReferenceDate
    }
}
