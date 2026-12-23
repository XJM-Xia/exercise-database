import Foundation

struct CatalogFile: Codable {
    let count: Int
    let source: String
    let license: CatalogLicense
    let about: String
    let exercises: [Exercise]
}

struct CatalogLicense: Codable {
    let name: String
    let url: String
    let attribution: String
    let note: String
}

struct Exercise: Codable, Identifiable, Hashable {
    let id: String
    let slug: String
    let name: String
    let aliases: [String]
    let primaryMuscles: [String]
    let secondaryMuscles: [String]
    let equipment: [String]
    let implementsNeeded: Int?
    let movementPattern: [String]
    let difficulty: String
    let durationSeconds: Double
    let packs: [String]
    let url: String
    let poster: String
    let preview: String
    let met: Double
    let mechanic: String?
    let forceType: String
    let isUnilateral: Bool

    var previewURL: URL? { URL(string: preview) }
    var posterURL: URL? { URL(string: poster) }
    var pageURL: URL? { URL(string: url) }
}

struct TaxonomiesFile: Codable {
    let count: Int
    let muscles: [TaxonomyItem]
    let equipment: [TaxonomyItem]
    let difficulties: [DifficultyItem]
    let patterns: [PatternItem]
}

struct TaxonomyItem: Codable, Identifiable, Hashable {
    let name: String
    let slug: String
    let count: Int
    let path: String
    var id: String { slug }
}

struct DifficultyItem: Codable, Identifiable, Hashable {
    let name: String
    let count: Int
    var id: String { name }
}

struct PatternItem: Codable, Identifiable, Hashable {
    let name: String
    let count: Int
    var id: String { name }
}

struct LocaleIndex: Codable {
    let schemaVersion: String
    let defaultLocale: String
    let totalLanguages: Int
    let locales: [LocaleIndexEntry]
    let totalExercises: Int
}

struct LocaleIndexEntry: Codable, Identifiable {
    let locale: String
    let nativeName: String
    let englishName: String
    let rtl: Bool
    let path: String
    var id: String { locale }
}

struct LocalePack: Codable {
    let locale: String
    let nativeName: String
    let englishName: String
    let rtl: Bool
    let muscles: [String: String]
    let equipment: [String: String]
    let movementPatterns: [String: String]
    let difficulties: [String: String]
    let exercises: [String: LocalizedExercise]
}

struct LocalizedExercise: Codable, Hashable {
    let name: String
    let aliases: [String]
    let description: String
}

struct CrosswalkFile: Codable {
    let byMovekitSlug: [String: [CrosswalkMatch]]
}

struct CrosswalkMatch: Codable, Hashable {
    let legacyId: String
    let legacyName: String
    let confidence: String
}

enum CatalogFilter: Hashable {
    case all
    case muscle(String)
    case equipment(String)
    case difficulty(String)
    case pattern(String)
}
