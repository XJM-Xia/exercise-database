import AVKit
import AppKit
import SwiftUI

struct ExerciseDetailView: View {
    @EnvironmentObject private var catalog: CatalogStore
    let exercise: Exercise
    @StateObject private var preview = PreviewSession()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(catalog.chineseName(for: exercise))
                        .font(.largeTitle.weight(.semibold))
                        .accessibilityIdentifier("detailChineseName")
                    Text(exercise.name)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("detailEnglishName")
                    Text("#\(exercise.id) · \(exercise.slug)")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }

                PreviewPane(preview: preview)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 280)
                    .background(Color.black.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .accessibilityIdentifier("previewPane")

                Text("动画和海报在打开本页时从官方评估预览地址加载，含水印，仅供开发、演示与评估。预览素材不包含在应用内。")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                section("要点") {
                    let description = catalog.description(for: exercise)
                    if description.isEmpty {
                        Text("暂无中文要点。")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(description)
                            .textSelection(.enabled)
                            .accessibilityIdentifier("detailKeyPoints")
                    }
                    labeled("别名", aliasesText)
                }

                section("动作信息") {
                    labeled("主要肌肉", exercise.primaryMuscles.map(catalog.chineseName(forMuscle:)).joined(separator: "、"))
                    labeled("辅助肌肉", joinOrDash(exercise.secondaryMuscles.map(catalog.chineseName(forMuscle:))))
                    labeled("器械", exercise.equipment.map(catalog.chineseName(forEquipment:)).joined(separator: "、"))
                    labeled("动作模式", joinOrDash(exercise.movementPattern.map(catalog.chineseName(forPattern:))))
                    labeled("难度", catalog.chineseName(forDifficulty: exercise.difficulty))
                    labeled("时长", String(format: "%.2f 秒", exercise.durationSeconds))
                    labeled("MET", String(format: "%.1f", exercise.met))
                    labeled("力学类型", catalog.mechanicLabel(exercise.mechanic))
                    labeled("发力类型", catalog.forceTypeLabel(exercise.forceType))
                    labeled("单侧动作", exercise.isUnilateral ? "是" : "否")
                    labeled("所需器械数量", exercise.implementsNeeded.map(String.init) ?? "—")
                    labeled("所属组合", joinOrDash(exercise.packs))
                    if let url = exercise.pageURL {
                        Link("在 MoveKit 查看", destination: url)
                    }
                }

                section("对照编号") {
                    labeled("ExerciseDB", crosswalkText(catalog.exerciseDBBySlug[exercise.slug]))
                    labeled("free-exercise-db", crosswalkText(catalog.freeDBBySlug[exercise.slug]))
                }

                section("其他语言名称") {
                    ForEach(catalog.localePacks, id: \.locale) { pack in
                        if pack.locale != "zh-CN", let localized = pack.exercises[exercise.slug] {
                            labeled(pack.nativeName, localized.name)
                        }
                    }
                }
            }
            .padding(24)
            .frame(maxWidth: 760, alignment: .leading)
        }
        .navigationTitle(catalog.chineseName(for: exercise))
        .onAppear {
            preview.load(preview: exercise.previewURL, poster: exercise.posterURL)
        }
        .onChange(of: exercise.id) { _, _ in
            preview.load(preview: exercise.previewURL, poster: exercise.posterURL)
        }
        .onDisappear {
            preview.reset()
        }
    }

    private var aliasesText: String {
        var seen = Set<String>()
        let combined = catalog.chineseAliases(for: exercise) + exercise.aliases
        let unique = combined.filter { seen.insert($0).inserted }
        return joinOrDash(unique)
    }

    private func crosswalkText(_ matches: [CrosswalkMatch]?) -> String {
        guard let matches, !matches.isEmpty else { return "—" }
        return matches.map { "\($0.legacyId) · \($0.legacyName)（\($0.confidence)）" }.joined(separator: "；")
    }

    private func joinOrDash(_ items: [String]) -> String {
        items.isEmpty ? "—" : items.joined(separator: "、")
    }

    @ViewBuilder
    private func section(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            content()
        }
    }

    private func labeled(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .foregroundStyle(.secondary)
                .frame(width: 108, alignment: .leading)
            Text(value)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .font(.body)
    }
}

struct PreviewPane: View {
    @ObservedObject var preview: PreviewSession

    var body: some View {
        ZStack {
            if let image = preview.posterImage, !preview.videoReady {
                Image(nsImage: image)
                    .resizable()
                    .scaledToFit()
                    .padding(8)
            }

            if let player = preview.player, preview.videoReady, !preview.videoFailed {
                PlayerView(player: player)
                    .accessibilityIdentifier("previewPlayer")
            }

            if preview.isLoading && !preview.videoReady && preview.posterImage == nil {
                ProgressView("正在加载预览…")
            }

            if preview.videoFailed {
                VStack(spacing: 8) {
                    if preview.posterImage == nil {
                        Image(systemName: "wifi.slash")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                    }
                    Text("预览无法加载")
                        .font(.headline)
                        .accessibilityIdentifier("previewUnavailable")
                    Text("仍可查看离线名称、要点和其他字段。动画和海报需要从官方预览地址加载。")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
            }
        }
        .aspectRatio(16 / 10, contentMode: .fit)
    }
}

private struct PlayerView: NSViewRepresentable {
    let player: AVPlayer

    func makeNSView(context: Context) -> AVPlayerView {
        let view = AVPlayerView()
        view.player = player
        view.controlsStyle = .inline
        view.videoGravity = .resizeAspect
        view.showsFullScreenToggleButton = true
        return view
    }

    func updateNSView(_ nsView: AVPlayerView, context: Context) {
        if nsView.player !== player {
            nsView.player = player
        }
        nsView.videoGravity = .resizeAspect
    }
}
