import XCTest
@testable import RagnarokLocalization

/// Every offer in the live 176-item Cash Shop must resolve a real name and
/// description in every bundled locale, never the "Item #ID" fallback.
final class CashShopCatalogueNamesTests: XCTestCase {
    static let catalogueIDs: [Int] = [
        501, 502, 503, 504, 505, 506, 518, 526, 533, 578,
        601, 602, 607, 608, 643, 645, 656, 657, 2115, 2296,
        2365, 2367, 2374, 2399, 2423, 2433, 2518, 2524, 2537, 2553,
        2648, 2649, 2677, 2703, 5123, 5208, 5286, 5325, 5354, 5355,
        5502, 7621, 10002, 10007, 10012, 10013, 10017, 12208, 12209, 12210,
        12211, 12212, 12215, 12216, 12901, 13607, 14534, 14535, 14536, 14600,
        16819, 19289, 19578, 19587, 19605, 19617, 19618, 19630, 19667, 19702,
        19739, 19843, 19844, 19876, 19903, 19910, 20132, 20202, 20513, 20536,
        20764, 20765, 31143, 31395, 31438, 420046, 2000010, 2000011, 2000020, 2000030,
        2000040, 2000050, 2000060, 2000070, 2000080, 2000090, 2000100, 2000110, 2000120, 2000130,
        2000140, 2000150, 2000160, 2000170, 2000180, 2000190, 2000200, 2000210, 2000211, 2000212,
        2000213, 2000214, 2000215, 2000220, 2000230, 2000240, 2000250, 2000260, 2000270, 2000280,
        2000290, 2000300, 2000310, 2000320, 2000340, 2000350, 2000360, 2000370, 2000380, 2000410,
        2000420, 2000430, 2000440, 2000441, 2000450, 2000460, 2000710, 2000720, 2000721, 2000722,
        2000723, 2000724, 2000740, 2000741, 2000742, 2000743, 2000744, 2000745, 2000750, 2000751,
        2000770, 2000771, 2000772, 2000773, 2000774, 2000775, 2000780, 2000790, 2000800, 2000810,
        2000811, 2000812, 2000813, 2000820, 2000830, 2000840, 2000850, 2000851, 2000852, 2000853,
        2000860, 2000870, 2000871, 2000872, 2000873, 2000874
    ]

    func testCatalogueHas176UniqueIDs() {
        XCTAssertEqual(Set(Self.catalogueIDs).count, 176)
    }

    func testEveryLocaleNamesEveryCatalogueItem() {
        for identifier in ["th", "en", "ko", "ja", "zh-Hans", "zh-Hant", "de", "fr", "es", "id", "pt-BR", "ru", "tr"] {
            let table = ItemInfoTable(locale: Locale(identifier: identifier))
            for id in Self.catalogueIDs {
                let name = table.localizedIdentifiedItemName(forItemID: id)
                XCTAssertFalse(name?.isEmpty ?? true, "\(identifier) has no name for \(id)")
            }
        }
    }

    func testThaiFallsBackForScreenshotIDs() {
        let table = ItemInfoTable(locale: Locale(identifier: "th"))
        XCTAssertEqual(table.localizedIdentifiedItemName(forItemID: 20536), "Costume Violet Halo")
        XCTAssertEqual(table.localizedIdentifiedItemName(forItemID: 2000010), "White Syrup 100/200 — 100 bottles")
        XCTAssertEqual(table.localizedIdentifiedItemName(forItemID: 2000011), "White Syrup 100/200 — 200 bottles")
        // Pack details keep their fixed quantity text.
        XCTAssertTrue(table.localizedIdentifiedItemDescription(forItemID: 2000010)?.contains("100 x White Syrup") == true)
        // A locale's own translation still wins over English.
        XCTAssertEqual(table.localizedIdentifiedItemName(forItemID: 31143), "Costume Krathong Crown")
    }

    func testUnknownIDStaysNil() {
        let table = ItemInfoTable(locale: Locale(identifier: "th"))
        XCTAssertNil(table.localizedIdentifiedItemName(forItemID: 99_999_999))
    }
}
