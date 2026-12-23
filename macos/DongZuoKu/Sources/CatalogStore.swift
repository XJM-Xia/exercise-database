import Foundation

@MainActor
final class CatalogStore: ObservableObject {
    @Published private(set) var exercises: [Exercise] = []
    @Published private(set) var taxonomies: TaxonomiesFile?
    @Published private(set) var chinese: LocalePack?
    @Published private(set) var localePacks: [LocalePack] = []
    @Published private(set) var localeIndex: LocaleIndex?
    @Published private(set) var exerciseDBBySlug: [String: [CrosswalkMatch]] = [:]
    @Published private(set) var freeDBBySlug: [String: [CrosswalkMatch]] = [:]
    @Published private(set) var loadError: String?
    @Published var searchText: String = ""
    @Published var filter: CatalogFilter = .all
    @Published var selectedID: String?

    private var searchIndex: [String: String] = [:]

    var selectedExercise: Exercise? {
        guard let selectedID else { return exercises.first }
        return exercises.first(where: { $0.id == selectedID }) ?? exercises.first
    }

    var filteredExercises: [Exercise] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return exercises.filter { exercise in
            matchesFilter(exercise) && matchesSearch(exercise, query: query)
        }
    }

    var filterTitle: String {
        switch filter {
        case .all:
            return "全部动作"
        case .muscle(let name):
            return chineseName(forMuscle: name)
        case .equipment(let name):
            return chineseName(forEquipment: name)
        case .difficulty(let name):
            return chineseName(forDifficulty: name)
        case .pattern(let name):
            return chineseName(forPattern: name)
        }
    }

    func load() {
        do {
            let catalog: CatalogFile = try decode("exercises", subdirectory: "data")
            let tax: TaxonomiesFile = try decode("taxonomies", subdirectory: "data")
            let index: LocaleIndex = try decode("index", subdirectory: "data/i18n")
            var packs: [LocalePack] = []
            for entry in index.locales {
                let fileName = URL(fileURLWithPath: entry.path).deletingPathExtension().lastPathComponent
                let pack: LocalePack = try decode(fileName, subdirectory: "data/i18n")
                packs.append(pack)
            }
            let zh = packs.first(where: { $0.locale == "zh-CN" })
            let exerciseDB: CrosswalkFile = try decode("crosswalk-exercisedb", subdirectory: "data")
            let freeDB: CrosswalkFile = try decode("crosswalk-free-exercise-db", subdirectory: "data")

            exercises = catalog.exercises
            taxonomies = tax
            localeIndex = index
            localePacks = packs
            chinese = zh
            exerciseDBBySlug = exerciseDB.byMovekitSlug
            freeDBBySlug = freeDB.byMovekitSlug
            searchIndex = Dictionary(uniqueKeysWithValues: catalog.exercises.map { exercise in
                (exercise.id, makeSearchBlob(for: exercise, packs: packs))
            })
            if selectedID == nil {
                selectedID = catalog.exercises.first?.id
            }
            loadError = nil
        } catch {
            loadError = "无法载入本地动作数据：\(error.localizedDescription)"
        }
    }

    func chineseExercise(for exercise: Exercise) -> LocalizedExercise? {
        chinese?.exercises[exercise.slug]
    }

    func chineseName(for exercise: Exercise) -> String {
        chineseExercise(for: exercise)?.name ?? exercise.name
    }

    func description(for exercise: Exercise) -> String {
        chineseExercise(for: exercise)?.description ?? ""
    }

    func chineseAliases(for exercise: Exercise) -> [String] {
        chineseExercise(for: exercise)?.aliases ?? []
    }

    func chineseName(forMuscle name: String) -> String {
        chinese?.muscles[name] ?? name
    }

    func chineseName(forEquipment name: String) -> String {
        chinese?.equipment[name] ?? name
    }

    func chineseName(forDifficulty name: String) -> String {
        chinese?.difficulties[name] ?? name
    }

    func chineseName(forPattern name: String) -> String {
        chinese?.movementPatterns[name] ?? name
    }

    func mechanicLabel(_ value: String?) -> String {
        switch value {
        case "compound": return "复合"
        case "isolation": return "孤立"
        case .some(let other): return other
        case .none: return "—"
        }
    }

    func forceTypeLabel(_ value: String) -> String {
        switch value {
        case "push": return "推"
        case "pull": return "拉"
        case "static": return "静力"
        case "hinge": return "髋铰链"
        case "other": return "其他"
        default: return value
        }
    }

    func legalText(named fileName: String) -> String {
        let nsName = fileName as NSString
        let resource = nsName.deletingPathExtension
        let ext = nsName.pathExtension
        let url: URL?
        if ext.isEmpty {
            url = Bundle.main.url(forResource: resource, withExtension: nil)
                ?? Bundle.main.url(forResource: fileName, withExtension: nil)
        } else {
            url = Bundle.main.url(forResource: resource, withExtension: ext)
        }
        guard let url, let text = try? String(contentsOf: url, encoding: .utf8) else {
            return "未能读取 \(fileName)。"
        }
        return text
    }

    private func matchesFilter(_ exercise: Exercise) -> Bool {
        switch filter {
        case .all:
            return true
        case .muscle(let name):
            return exercise.primaryMuscles.contains(name)
        case .equipment(let name):
            return exercise.equipment.contains(name)
        case .difficulty(let name):
            return exercise.difficulty == name
        case .pattern(let name):
            return exercise.movementPattern.contains(name)
        }
    }

    private func matchesSearch(_ exercise: Exercise, query: String) -> Bool {
        guard !query.isEmpty else { return true }
        let blob = searchIndex[exercise.id] ?? ""
        return blob.localizedStandardContains(query)
    }

    private func makeSearchBlob(for exercise: Exercise, packs: [LocalePack]) -> String {
        var parts: [String] = [
            exercise.name,
            exercise.slug,
            exercise.id,
            exercise.aliases.joined(separator: " "),
            exercise.primaryMuscles.joined(separator: " "),
            exercise.secondaryMuscles.joined(separator: " "),
            exercise.equipment.joined(separator: " "),
            exercise.movementPattern.joined(separator: " "),
            exercise.difficulty
        ]
        for pack in packs {
            if let localized = pack.exercises[exercise.slug] {
                parts.append(localized.name)
                parts.append(localized.description)
                parts.append(localized.aliases.joined(separator: " "))
            }
            parts.append(contentsOf: exercise.primaryMuscles.compactMap { pack.muscles[$0] })
            parts.append(contentsOf: exercise.equipment.compactMap { pack.equipment[$0] })
        }
        return parts.joined(separator: "\n")
    }

    private func decode<T: Decodable>(_ name: String, subdirectory: String) throws -> T {
        guard let url = Bundle.main.url(forResource: name, withExtension: "json", subdirectory: subdirectory) else {
            throw CatalogError.missingResource("\(subdirectory)/\(name).json")
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}

enum CatalogError: LocalizedError {
    case missingResource(String)

    var errorDescription: String? {
        switch self {
        case .missingResource(let path):
            return "缺少打包资源 \(path)"
        }
    }
}
