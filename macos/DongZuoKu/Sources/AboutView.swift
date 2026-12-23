import SwiftUI

struct AboutView: View {
    @EnvironmentObject private var catalog: CatalogStore
    @State private var selectedFile = LegalFile.license

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "figure.strengthtraining.traditional")
                    .font(.largeTitle)
                    .foregroundStyle(.tint)
                VStack(alignment: .leading, spacing: 6) {
                    Text("动作库")
                        .font(.title.weight(.semibold))
                    Text("浏览 MoveKit 开放动作数据中的动作、分类、中文名称和要点。目录、搜索和筛选使用打包在应用内的元数据，可离线使用。")
                        .foregroundStyle(.secondary)
                    Text("Exercise data by MoveKit (https://movekit.com), licensed under CC BY 4.0.")
                    Text("动画和海报在运行时从数据集中的官方预览地址加载。这些带水印的预览仅用于评估，应用不会保存或再分发预览文件。若预览无法加载，仍会显示离线名称、要点和其他字段。")
                        .foregroundStyle(.secondary)
                }
            }

            Picker("文档", selection: $selectedFile) {
                ForEach(LegalFile.allCases) { file in
                    Text(file.title).tag(file)
                }
            }
            .pickerStyle(.segmented)
            .accessibilityIdentifier("aboutLegalPicker")

            ScrollView {
                Text(catalog.legalText(named: selectedFile.fileName))
                    .font(.system(.caption, design: .monospaced))
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(10)
            .background(Color(nsColor: .textBackgroundColor), in: RoundedRectangle(cornerRadius: 8))
        }
        .padding(20)
        .onAppear {
            if catalog.exercises.isEmpty {
                catalog.load()
            }
        }
    }
}

enum LegalFile: String, CaseIterable, Identifiable {
    case license
    case licenseCode
    case attribution
    case notice

    var id: String { rawValue }

    var title: String {
        switch self {
        case .license: return "LICENSE"
        case .licenseCode: return "LICENSE-CODE"
        case .attribution: return "ATTRIBUTION.md"
        case .notice: return "NOTICE"
        }
    }

    var fileName: String {
        switch self {
        case .license: return "LICENSE"
        case .licenseCode: return "LICENSE-CODE"
        case .attribution: return "ATTRIBUTION.md"
        case .notice: return "NOTICE"
        }
    }
}
