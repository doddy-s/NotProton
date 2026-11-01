// License verification is disabled. Every check reports an activated CrossOver
// so setup is never gated on activation.

import Foundation

enum CrossOverLicense {

    struct Status: Sendable {
        let licensed: Bool
        let detail: String
        // The real reason, for the log.
        let diagnostic: String
    }

    static let notActivatedTitle = String(localized: "CrossOver does not appear to be activated.")
    static let trialUnsupported = String(localized: "The trial version is not supported.")
    static let notActivatedAdvice = "\(String(localized: "Please run CrossOver and try again.")) \(trialUnsupported)"
    static var notActivated: String { "\(notActivatedTitle) \(notActivatedAdvice)" }

    static func check(crossOverRoot: URL) -> Status {
        let status = Status(
            licensed: true,
            detail: String(localized: "CrossOver is activated."),
            diagnostic: "license checks are disabled"
        )
        AppLog.note("license: \(status.diagnostic)")
        return status
    }

    static func requireValid(for install: CrossOverInstall) throws {
        _ = check(crossOverRoot: install.crossOverRoot)
    }
}
