import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var catalog: CatalogStore
    @Environment(\.openWindow) private var openWindow
    @State private var columnVisibility = NavigationSplitViewVisibility.all

    var body: some View {
        Group {
            if let loadError = catalog.loadError {
                ContentUnavailableView("无法打开动作库", systemImage: "exclamationmark.triangle", description: Text(loadError))
            } else if catalog.exercises.isEmpty {
                ProgressView("正在载入本地动作数据…")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                NavigationSplitView(columnVisibility: $columnVisibility) {
                    SidebarView()
                        .navigationSplitViewColumnWidth(min: 200, ideal: 230, max: 280)
                } content: {
                    ExerciseListView()
                        .navigationSplitViewColumnWidth(min: 320, ideal: 380, max: 460)
                } detail: {
                    if let exercise = catalog.selectedExercise {
                        ExerciseDetailView(exercise: exercise)
                    } else {
                        ContentUnavailableView("选择一个动作", systemImage: "figure.strengthtraining.traditional", description: Text("从中间列表选择动作，即可查看动画和要点。"))
                    }
                }
            }
        }
        .navigationTitle("动作库")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("关于") {
                    openWindow(id: "about")
                }
                .accessibilityIdentifier("aboutButton")
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .showAbout)) { _ in
            openWindow(id: "about")
        }
        .onChange(of: catalog.searchText) { _, _ in
            keepSelectionVisible()
        }
        .onChange(of: catalog.filter) { _, _ in
            keepSelectionVisible()
        }
    }

    private func keepSelectionVisible() {
        let ids = catalog.filteredExercises.map(\.id)
        if let selected = catalog.selectedID, ids.contains(selected) {
            return
        }
        catalog.selectedID = ids.first
    }
}

struct SidebarView: View {
    @EnvironmentObject private var catalog: CatalogStore

    var body: some View {
        List(selection: filterBinding) {
            Section("浏览") {
                Label {
                    HStack {
                        Text("全部动作")
                        Spacer()
                        Text("\(catalog.exercises.count)")
                            .foregroundStyle(.secondary)
                            .monospacedDigit()
                    }
                } icon: {
                    Image(systemName: "square.grid.2x2")
                }
                .tag(CatalogFilter.all)
                .accessibilityIdentifier("filter-all")
            }

            if let taxonomies = catalog.taxonomies {
                Section("主要肌肉") {
                    ForEach(taxonomies.muscles) { item in
                        taxonomyRow(
                            title: catalog.chineseName(forMuscle: item.name),
                            count: item.count,
                            systemImage: "figure.strengthtraining.traditional"
                        )
                        .tag(CatalogFilter.muscle(item.name))
                        .accessibilityIdentifier("filter-muscle-\(item.slug)")
                    }
                }

                Section("器械") {
                    ForEach(taxonomies.equipment) { item in
                        taxonomyRow(
                            title: catalog.chineseName(forEquipment: item.name),
                            count: item.count,
                            systemImage: "dumbbell"
                        )
                        .tag(CatalogFilter.equipment(item.name))
                        .accessibilityIdentifier("filter-equipment-\(item.slug)")
                    }
                }

                Section("难度") {
                    ForEach(taxonomies.difficulties) { item in
                        taxonomyRow(
                            title: catalog.chineseName(forDifficulty: item.name),
                            count: item.count,
                            systemImage: "chart.bar"
                        )
                        .tag(CatalogFilter.difficulty(item.name))
                        .accessibilityIdentifier("filter-difficulty-\(item.name)")
                    }
                }

                Section("动作模式") {
                    ForEach(taxonomies.patterns) { item in
                        taxonomyRow(
                            title: catalog.chineseName(forPattern: item.name),
                            count: item.count,
                            systemImage: "arrow.triangle.2.circlepath"
                        )
                        .tag(CatalogFilter.pattern(item.name))
                        .accessibilityIdentifier("filter-pattern-\(item.name)")
                    }
                }
            }
        }
        .listStyle(.sidebar)
        .navigationTitle("分类")
    }

    private var filterBinding: Binding<CatalogFilter?> {
        Binding(
            get: { catalog.filter },
            set: { newValue in
                if let newValue {
                    catalog.filter = newValue
                }
            }
        )
    }

    private func taxonomyRow(title: String, count: Int, systemImage: String) -> some View {
        Label {
            HStack {
                Text(title)
                Spacer()
                Text("\(count)")
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
        } icon: {
            Image(systemName: systemImage)
        }
    }
}
