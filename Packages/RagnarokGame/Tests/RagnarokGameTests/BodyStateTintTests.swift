import RagnarokConstants
import Testing
@testable import RagnarokGame

struct BodyStateTintTests {
    @Test func frozenAndStonedMonstersAreTinted() {
        #expect(BodyStateTint.color(for: .freeze) == SIMD3<Float>(0.45, 0.75, 1.0))
        #expect(BodyStateTint.color(for: .stone) == SIMD3<Float>(0.55, 0.55, 0.55))
        #expect(BodyStateTint.color(for: .none) == SIMD3<Float>(1, 1, 1))
        #expect(BodyStateTint.color(for: .stun) == SIMD3<Float>(1, 1, 1))
    }
}
