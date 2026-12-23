import AppKit
import SwiftUI

struct ExerciseListView: View {
    @EnvironmentObject private var catalog: CatalogStore

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(catalog.filterTitle)
                    .font(.headline)
                Spacer()
                Text("\(catalog.filteredExercises.count) 项")
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
                    .accessibilityIdentifier("resultCount")
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 8)

            TextField("搜索名称、别名、肌肉或器械", text: $catalog.searchText)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
                .accessibilityIdentifier("searchField")

            List(catalog.filteredExercises, selection: $catalog.selectedID) { exercise in
                ExerciseRow(exercise: exercise)
                    .tag(exercise.id)
                    .accessibilityIdentifier("exercise-\(exercise.slug)")
            }
            .listStyle(.inset)
            .accessibilityIdentifier("catalogList")
        }
        .navigationTitle(catalog.filterTitle)
    }
}

struct ExerciseRow: View {
    @EnvironmentObject private var catalog: CatalogStore
    let exercise: Exercise
    @State private var thumbnail: NSImage?

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(nsColor: .quaternaryLabelColor).opacity(0.25))
                if let thumbnail {
                    Image(nsImage: thumbnail)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: "figure.strengthtraining.traditional")
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 64, height: 48)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(catalog.chineseName(for: exercise))
                    .font(.body.weight(.semibold))
                    .lineLimit(1)
                Text(exercise.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Text(metaLine)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
        .onAppear(perform: loadThumbnail)
        .onChange(of: exercise.slug) { _, _ in
            thumbnail = nil
            loadThumbnail()
        }
    }

    private var metaLine: String {
        let muscles = exercise.primaryMuscles.map(catalog.chineseName(forMuscle:)).joined(separator: " · ")
        let equipment = exercise.equipment.map(catalog.chineseName(forEquipment:)).joined(separator: " · ")
        return "\(muscles) · \(equipment)"
    }

    private func loadThumbnail() {
        guard let url = exercise.posterURL else { return }
        ThumbnailCache.shared.image(for: url) { image in
            thumbnail = image
        }
    }
}
