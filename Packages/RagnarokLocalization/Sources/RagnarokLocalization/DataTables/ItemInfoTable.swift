//
//  ItemInfoTable.swift
//  RagnarokLocalization
//
//  Created by Leon Li on 2024/5/28.
//

import Foundation

struct ItemInfo: Decodable {
    var unidentifiedItemName: String?
    var unidentifiedItemDescription: String?
    var identifiedItemName: String?
    var identifiedItemDescription: String?
}

final public class ItemInfoTable {
    let itemInfosByID: [Int : ItemInfo]

    public convenience init() {
        let language = Bundle.main.preferredLocalizations.first
        self.init(locale: language.map { Locale(identifier: $0) } ?? .current)
    }

    public init(locale: Locale) {
        let resources = Bundle.module
        let available = resources.localizations
        // Prefer the actual .lproj, including its on-disk capitalization.
        let identifiers = [locale.identifier.replacingOccurrences(of: "_", with: "-"),
                           locale.language.languageCode?.identifier].compactMap { $0 }
        let language = identifiers.lazy.compactMap { tag in
            available.first { $0.caseInsensitiveCompare(tag) == .orderedSame }
        }.first ?? Bundle.preferredLocalizations(from: available, forPreferences: [locale.identifier]).first
        let primary = language.flatMap { Self.load(resources, language: $0) } ?? [:]
        // Custom catalogue items are authored in English only. Fill any missing
        // field per item from English so another locale never shows "Item #ID".
        let english = language?.lowercased().hasPrefix("en") == true ? [:] : (Self.load(resources, language: "en") ?? [:])
        self.itemInfosByID = primary.merging(english) { local, fallback in
            ItemInfo(unidentifiedItemName: Self.nonEmpty(local.unidentifiedItemName) ?? fallback.unidentifiedItemName,
                     unidentifiedItemDescription: Self.nonEmpty(local.unidentifiedItemDescription) ?? fallback.unidentifiedItemDescription,
                     identifiedItemName: Self.nonEmpty(local.identifiedItemName) ?? fallback.identifiedItemName,
                     identifiedItemDescription: Self.nonEmpty(local.identifiedItemDescription) ?? fallback.identifiedItemDescription)
        }
    }

    private static func nonEmpty(_ value: String?) -> String? {
        value.flatMap { $0.isEmpty ? nil : $0 }
    }

    private static func load(_ resources: Bundle, language: String) -> [Int : ItemInfo]? {
        guard let directory = resources.url(forResource: language, withExtension: "lproj"),
              let url = Bundle(url: directory)?.url(forResource: "ItemInfo", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode([Int : ItemInfo].self, from: data)
    }

    public func localizedIdentifiedItemName(forItemID itemID: Int) -> String? {
        itemInfosByID[itemID]?.identifiedItemName
    }

    public func localizedUnidentifiedItemName(forItemID itemID: Int) -> String? {
        itemInfosByID[itemID]?.unidentifiedItemName
    }

    public func localizedUnidentifiedItemDescription(forItemID itemID: Int) -> String? {
        itemInfosByID[itemID]?.unidentifiedItemDescription
    }

    public func localizedIdentifiedItemDescription(forItemID itemID: Int) -> String? {
        itemInfosByID[itemID]?.identifiedItemDescription
    }
}
