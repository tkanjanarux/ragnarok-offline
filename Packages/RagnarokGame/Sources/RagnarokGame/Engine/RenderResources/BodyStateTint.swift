import RagnarokConstants
import simd

/// Visible cue for body states the server reports in opt1 (e.g. Frost Diver, Storm Gust, Stone Curse).
enum BodyStateTint {
    static func color(for state: StatusChangeOption1) -> SIMD3<Float> {
        switch state {
        case .freeze: [0.45, 0.75, 1.0]
        case .stone, .stonewait: [0.55, 0.55, 0.55]
        default: [1, 1, 1]
        }
    }
}
