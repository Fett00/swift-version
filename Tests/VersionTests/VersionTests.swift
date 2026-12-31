import Testing
import Foundation
@testable import Version

@Suite
struct BasicTests {

    @Test func initFromStringLiteralTest() async throws {
        #expect(Version(stringLiteral: "10").description == "10.0.0")
        #expect(Version(stringLiteral: "10.1").description == "10.1.0")
        #expect(Version(stringLiteral: "0.1").description == "0.1.0")
        #expect(Version(stringLiteral: "0.1.5").description == "0.1.5")
        #expect(Version(stringLiteral: "0.0.5").description == "0.0.5")
        #expect(Version(stringLiteral: "10.1.5").description == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").description == "10.1.5-alpha.1")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").description == "10.1.5-alpha.1+m1")

        #expect(Version(stringLiteral: "v0.1.5").description == "0.1.5")
        #expect(Version(stringLiteral: "v10.1.5").description == "10.1.5")
        #expect(Version(stringLiteral: "v10.1.5-alpha.1").description == "10.1.5-alpha.1")
        #expect(Version(stringLiteral: "v10.1.5-alpha.1+m1").description == "10.1.5-alpha.1+m1")

        #expect(Version(stringLiteral: "0.0.0").description == "0.0.0")
        #expect(Version(stringLiteral: "not a version").description == "0.0.0")
    }

    @Test func initFromStringDescriptionTest() async throws {
        #expect(Version.init("10")?.description == "10.0.0")
        #expect(Version.init("10.1")?.description == "10.1.0")
        #expect(Version.init("0.1")?.description == "0.1.0")
        #expect(Version.init("0.1.5")?.description == "0.1.5")
        #expect(Version.init("0.0.5")?.description == "0.0.5")
        #expect(Version.init("10.1.5")?.description == "10.1.5")
        #expect(Version.init("10.1.5-alpha.1")?.description == "10.1.5-alpha.1")
        #expect(Version.init("10.1.5-alpha.1+m1")?.description == "10.1.5-alpha.1+m1")

        #expect(Version.init("v0.1.5")?.description == "0.1.5")
        #expect(Version.init("v10.1.5")?.description == "10.1.5")
        #expect(Version.init("v10.1.5-alpha.1")?.description == "10.1.5-alpha.1")
        #expect(Version.init("v10.1.5-alpha.1+m1")?.description == "10.1.5-alpha.1+m1")

        #expect(Version.init("not a version") == nil)
        #expect(Version.init("") == nil)
    }

    @Test func hyphenatedBuildMetadataTest() throws {
        let input = "1.2.3+build-42.sha-abc"
        let version = try #require(Version(input))
        #expect(version.prereleaseIdentifiers.isEmpty)
        #expect(version.metadataIdentifiers == ["build-42", "sha-abc"])
        #expect(version.description == input)

        let literal: Version = "v1.2.3+build-42"
        #expect(literal.description == "1.2.3+build-42")

        let data = try JSONEncoder().encode(input)
        let decoded = try JSONDecoder().decode(Version.self, from: data)
        #expect(decoded.description == input)

        let prerelease: Version = "1.2.3-rc-1+build-42"
        #expect(prerelease.prereleaseIdentifiers == ["rc-1"])
        #expect(prerelease.metadataIdentifiers == ["build-42"])
    }

    @Test func initFromBasicLiteralTest() async throws {
        #expect(Version(major: 10, minor: 0, patch: 0).description == "10.0.0")
        #expect(Version(major: 10, minor: 1, patch: 0).description == "10.1.0")
        #expect(Version(major: 0, minor: 1, patch: 0).description == "0.1.0")
        #expect(Version(major: 0, minor: 1, patch: 5).description == "0.1.5")
        #expect(Version(major: 0, minor: 0, patch: 5).description == "0.0.5")
        #expect(Version(major: 10, minor: 1, patch: 5).description == "10.1.5")
    }

    @Test func initFromBinaryIntegerTest() async throws {
        #expect(Version(major: Int(1), minor: Int(0), patch: Int(0)).description == "1.0.0")
        #expect(Version(major: Int(1), minor: Int(1), patch: Int(0)).description == "1.1.0")
        #expect(Version(major: Int(0), minor: Int(1), patch: Int(0)).description == "0.1.0")
        #expect(Version(major: Int(0), minor: Int(1), patch: Int(5)).description == "0.1.5")
        #expect(Version(major: Int(0), minor: Int(0), patch: Int(5)).description == "0.0.5")
        #expect(Version(major: Int(1), minor: Int(1), patch: Int(5)).description == "1.1.5")

        #expect(Version(major: Int8(1), minor: Int8(0), patch: Int8(0)).description == "1.0.0")
        #expect(Version(major: Int8(1), minor: Int8(1), patch: Int8(0)).description == "1.1.0")
        #expect(Version(major: Int8(0), minor: Int8(1), patch: Int8(0)).description == "0.1.0")
        #expect(Version(major: Int8(0), minor: Int8(1), patch: Int8(5)).description == "0.1.5")
        #expect(Version(major: Int8(0), minor: Int8(0), patch: Int8(5)).description == "0.0.5")
        #expect(Version(major: Int8(1), minor: Int8(1), patch: Int8(5)).description == "1.1.5")

        #expect(Version(major: UInt8(1), minor: UInt8(0), patch: UInt8(0)).description == "1.0.0")
        #expect(Version(major: UInt8(1), minor: UInt8(1), patch: UInt8(0)).description == "1.1.0")
        #expect(Version(major: UInt8(0), minor: UInt8(1), patch: UInt8(0)).description == "0.1.0")
        #expect(Version(major: UInt8(0), minor: UInt8(1), patch: UInt8(5)).description == "0.1.5")
        #expect(Version(major: UInt8(0), minor: UInt8(0), patch: UInt8(5)).description == "0.0.5")
        #expect(Version(major: UInt8(1), minor: UInt8(1), patch: UInt8(5)).description == "1.1.5")
    }

    @Test func encodeToJsonTest() async throws {
        struct TestVersion: Encodable {
            let version: Version
        }

        let model = TestVersion(version: "2.12.35")
        let stringData = String(data: try JSONEncoder().encode(model), encoding: .utf8)
        #expect(stringData == "{\"version\":\"2.12.35\"}")
    }

    @Test func decodeFromJsonTest() async throws {
        struct TestVersion: Decodable {
            let version: Version
        }

        let rawJson =
    """
    {"version": "2.12.35"}
    """
        let data = rawJson.data(using: .utf8)
        #expect(try JSONDecoder().decode(TestVersion.self, from: data!).version == .init(stringLiteral: "2.12.35"))
    }

    @Test func compareTwoVersionsTest() async throws {
        // Greater
        #expect(Version(stringLiteral: "9.0.0") > Version(stringLiteral: "8.0.0"))
        #expect(Version(stringLiteral: "9.1.0") > Version(stringLiteral: "9.0.0"))
        #expect(Version(stringLiteral: "9.1.1") > Version(stringLiteral: "9.1.0"))
        #expect(Version(stringLiteral: "9.10.5") > Version(stringLiteral: "9.5.10"))
        #expect(Version(stringLiteral: "10.1.5-beta") > Version(stringLiteral: "10.1.5-alpha"))
        #expect(Version(stringLiteral: "1.0.0") > Version(stringLiteral: "1.0.0-alpha"))
        #expect(Version(stringLiteral: "10.1.5-alpha.1") > Version(stringLiteral: "10.1.5-alpha"))
        #expect(Version(stringLiteral: "1.0.0") > Version(stringLiteral: "1.0.0-rc.1"))
        #expect(Version(stringLiteral: "1.0.0-beta") > Version(stringLiteral: "1.0.0-1"))

        // Lower
        #expect(Version(stringLiteral: "1.0.0-alpha") < Version(stringLiteral: "1.0.0-alpha.1"))
        #expect(Version(stringLiteral: "1.0.0-alpha.1") < Version(stringLiteral: "1.0.0-alpha.beta"))
        #expect(Version(stringLiteral: "1.0.0-alpha.beta") < Version(stringLiteral: "1.0.0-beta"))
        #expect(Version(stringLiteral: "1.0.0-beta") < Version(stringLiteral: "1.0.0-beta.2"))
        #expect(Version(stringLiteral: "1.0.0-beta.2") < Version(stringLiteral: "1.0.0-beta.11"))
        #expect(Version(stringLiteral: "1.0.0-beta.11") < Version(stringLiteral: "1.0.0-rc.1"))
        #expect(Version(stringLiteral: "1.0.0-rc.1") < Version(stringLiteral: "1.0.0"))

        // Negative
        #expect((Version(stringLiteral: "1.0.0-10") < Version(stringLiteral: "1.0.0-5")) == false)
        #expect((Version(stringLiteral: "1.0.0-5") < Version(stringLiteral: "1.0.0-5")) == false)
        #expect(Version(stringLiteral: "1.0.0-1") < Version(stringLiteral: "1.0.0-rc"))
        #expect((Version(stringLiteral: "1.0.0-rc") < Version(stringLiteral: "1.0.0-1")) == false)
        #expect((Version(stringLiteral: "1.0.0") < Version(stringLiteral: "1.0.0-rc")) == false)
        #expect((Version(stringLiteral: "2.0.0") < Version(stringLiteral: "1.9.9")) == false)
    }

    @Test func equationTwoVersionsTest() async throws {
        // Equal
        #expect(Version(stringLiteral: "10.0.0") == Version(stringLiteral: "10.0.0"))
        #expect(Version(stringLiteral: "10") == Version(stringLiteral: "10.0.0"))
        #expect(Version(stringLiteral: "10.1") == Version(stringLiteral: "10.1"))
        #expect(Version(stringLiteral: "10.1") == Version(stringLiteral: "10.1.0"))
        #expect(Version(stringLiteral: "10.1.5") == Version(stringLiteral: "10.1.5"))
        #expect(Version(stringLiteral: "10.1.5-alpha") == Version(stringLiteral: "10.1.5-alpha"))
        #expect(Version(stringLiteral: "10.1.5-alpha.1") == Version(stringLiteral: "10.1.5-alpha.1"))

        // Not equal
        #expect(Version(stringLiteral: "10.1.5-alpha.1") != Version(stringLiteral: "10.1.5-alpha"))
    }

    @Test func formattedStringTest() async throws {

        // Compact
        #expect(Version(stringLiteral: "10").formattedStringRepresentation(.compact) == "10")
        #expect(Version(stringLiteral: "10.1").formattedStringRepresentation(.compact) == "10.1")
        #expect(Version(stringLiteral: "0.1").formattedStringRepresentation(.compact) == "0.1")
        #expect(Version(stringLiteral: "0.1.5").formattedStringRepresentation(.compact) == "0.1.5")
        #expect(Version(stringLiteral: "0.0.5").formattedStringRepresentation(.compact) == "0.0.5")
        #expect(Version(stringLiteral: "10.1.5").formattedStringRepresentation(.compact) == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").formattedStringRepresentation(.compact) == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").formattedStringRepresentation(.compact) == "10.1.5")

        // Short
        #expect(Version(stringLiteral: "10").formattedStringRepresentation(.short) == "10.0")
        #expect(Version(stringLiteral: "10.1").formattedStringRepresentation(.short) == "10.1")
        #expect(Version(stringLiteral: "0.1").formattedStringRepresentation(.short) == "0.1")
        #expect(Version(stringLiteral: "0.1.5").formattedStringRepresentation(.short) == "0.1.5")
        #expect(Version(stringLiteral: "0.0.5").formattedStringRepresentation(.short) == "0.0.5")
        #expect(Version(stringLiteral: "10.1.5").formattedStringRepresentation(.short) == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").formattedStringRepresentation(.short) == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").formattedStringRepresentation(.short) == "10.1.5")

        // Full
        #expect(Version(stringLiteral: "10").formattedStringRepresentation(.full) == "10.0.0")
        #expect(Version(stringLiteral: "10.1").formattedStringRepresentation(.full) == "10.1.0")
        #expect(Version(stringLiteral: "0.1").formattedStringRepresentation(.full) == "0.1.0")
        #expect(Version(stringLiteral: "0.1.5").formattedStringRepresentation(.full) == "0.1.5")
        #expect(Version(stringLiteral: "0.0.5").formattedStringRepresentation(.full) == "0.0.5")
        #expect(Version(stringLiteral: "10.1.5").formattedStringRepresentation(.full) == "10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").formattedStringRepresentation(.full) == "10.1.5-alpha.1")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").formattedStringRepresentation(.full) == "10.1.5-alpha.1+m1")

        // Pretty
        #expect(Version(stringLiteral: "10").formattedStringRepresentation(.pretty) == "v10.0.0")
        #expect(Version(stringLiteral: "10.1").formattedStringRepresentation(.pretty) == "v10.1.0")
        #expect(Version(stringLiteral: "0.1").formattedStringRepresentation(.pretty) == "v0.1.0")
        #expect(Version(stringLiteral: "0.1.5").formattedStringRepresentation(.pretty) == "v0.1.5")
        #expect(Version(stringLiteral: "0.0.5").formattedStringRepresentation(.pretty) == "v0.0.5")
        #expect(Version(stringLiteral: "10.1.5").formattedStringRepresentation(.pretty) == "v10.1.5")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").formattedStringRepresentation(.pretty) == "v10.1.5-alpha.1")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").formattedStringRepresentation(.pretty) == "v10.1.5-alpha.1+m1")
    }

    @Test func descriptionStringTest() async throws {
        // Description
        #expect(String(describing: Version(stringLiteral: "10")) == "10.0.0")
        #expect(String(describing: Version(stringLiteral: "10.1")) == "10.1.0")
        #expect(String(describing: Version(stringLiteral: "0.1")) == "0.1.0")
        #expect(String(describing: Version(stringLiteral: "0.1.5")) == "0.1.5")
        #expect(String(describing: Version(stringLiteral: "0.0.5")) == "0.0.5")
        #expect(String(describing: Version(stringLiteral: "10.1.5")) == "10.1.5")
        #expect(String(describing: Version(stringLiteral: "10.1.5-alpha.1")) == "10.1.5-alpha.1")
        #expect(String(describing: Version(stringLiteral: "10.1.5-alpha.1+m1")) == "10.1.5-alpha.1+m1")

        // Debug description
        #expect(Version(stringLiteral: "10.1.5").debugDescription == "Version(major: 10, minor: 1, patch: 5)")
        #expect(Version(stringLiteral: "10.1.5-alpha.1").debugDescription == "Version(major: 10, minor: 1, patch: 5, preReleaseIdentifiers: [\"alpha\", \"1\"])")
        #expect(Version(stringLiteral: "10.1.5-alpha.1+m1").debugDescription == "Version(major: 10, minor: 1, patch: 5, preReleaseIdentifiers: [\"alpha\", \"1\"], metadataIdentifiers: [\"m1\"])")
    }

    @Test func twoVersionCompatibilityTest() async throws {
        #expect(Version(major: 10, minor: 0, patch: 0)
            .isCompatible(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 10, minor: 1, patch: 0)
            .isCompatible(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 10, minor: 0, patch: 5)
            .isCompatible(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 11, minor: 0, patch: 0)
            .isCompatible(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 10, minor: 0, patch: 0)
            .isCompatible(Version(major: 11, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 11, minor: 5, patch: 0)
            .isCompatible(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 11, minor: 0, patch: 1)
            .isCompatible(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 11, minor: 5, patch: 1)
            .isCompatible(Version(major: 10, minor: 0, patch: 0)) == false
        )
    }

    @Test func twoVersionHasBrakingChangesTest() async throws {
        #expect(Version(major: 10, minor: 0, patch: 0)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 10, minor: 1, patch: 0)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 10, minor: 0, patch: 5)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0)) == false
        )
        #expect(Version(major: 11, minor: 0, patch: 0)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 10, minor: 0, patch: 0)
            .hasBreakingChanges(Version(major: 11, minor: 0, patch: 0))
        )
        #expect(Version(major: 11, minor: 5, patch: 0)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 11, minor: 0, patch: 1)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0))
        )
        #expect(Version(major: 11, minor: 5, patch: 1)
            .hasBreakingChanges(Version(major: 10, minor: 0, patch: 0))
        )
    }

    @Test func twoVersionDiffTest() async throws {
        #expect(Version(major: 10, minor: 0, patch: 0)
            .diff(Version(major: 10, minor: 0, patch: 0))
            .description == "0.0.0"
        )

        #expect(Version(major: 11, minor: 0, patch: 0)
            .diff(Version(major: 10, minor: 0, patch: 0))
            .description == "1.0.0"
        )

        #expect(Version(major: 10, minor: 5, patch: 0)
            .diff(Version(major: 10, minor: 1, patch: 0))
            .description == "0.4.0"
        )

        #expect(Version(major: 10, minor: 0, patch: 2)
            .diff(Version(major: 10, minor: 0, patch: 1))
            .description == "0.0.1"
        )

        #expect(Version(major: 10, minor: 0, patch: 2, prereleaseIdentifiers: ["alpha", "1", "early"])
            .diff(Version(major: 10, minor: 0, patch: 1))
            .description == "0.0.1-1.alpha.early"
        )

        #expect(Version(major: 10, minor: 0, patch: 2, prereleaseIdentifiers: ["alpha", "1", "early"])
            .diff(Version(major: 10, minor: 0, patch: 1, prereleaseIdentifiers: ["alpha", "1"]))
            .description == "0.0.1-early"
        )

        #expect(Version(major: 10, minor: 0, patch: 2, metadataIdentifiers: ["alpha", "1", "early"])
            .diff(Version(major: 10, minor: 0, patch: 1))
            .description == "0.0.1+1.alpha.early"
        )

        #expect(Version(major: 10, minor: 0, patch: 2, metadataIdentifiers: ["alpha", "1", "early"])
            .diff(Version(major: 10, minor: 0, patch: 1, metadataIdentifiers: ["alpha", "1"]))
            .description == "0.0.1+early"
        )
    }

    @Test func testFoundation() async throws {
        #expect(Bundle.main.version?.formattedStringRepresentation(.short) == Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String)
        #expect(Bundle.main.minimalSystemVersion?.formattedStringRepresentation(.short) == Bundle.main.infoDictionary?["CFBundleMinimumOSVersion"] as? String)

    }
}
