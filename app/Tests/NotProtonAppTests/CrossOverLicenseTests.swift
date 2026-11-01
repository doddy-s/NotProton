import Foundation
import Testing

@testable import NotProtonApp

// License verification is disabled, so a bundle with no key or license still counts
// as activated and setup never refuses for licensing.
@Suite("CrossOver license")
struct CrossOverLicenseTests {

    @Test("A bundle without a key or license still reports activated")
    func alwaysSucceeds() {
        let status = CrossOverLicense.check(
            crossOverRoot: URL(filePath: "/nonexistent/CrossOver.app")
        )

        #expect(status.licensed)
        #expect(status.diagnostic == "license checks are disabled")
    }

    @Test("requireValid accepts an install it cannot inspect")
    func requireValidAlwaysPasses() throws {
        let install = CrossOverInstall(
            bundle: URL(filePath: "/nonexistent/CrossOver.app"),
            releaseVersion: nil,
            support: .unreadable
        )

        try CrossOverLicense.requireValid(for: install)
    }
}
