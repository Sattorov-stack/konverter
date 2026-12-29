import AppKit
import SwiftUI

struct KonverterGuideView: View {
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.system(size: 30))
                    .foregroundStyle(.teal)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Конвертер (Konverter)")
                        .font(.title2.bold())
                    Text("Мгновенная конвертация фото, видео, аудио, PDF и документов")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Divider()

            VStack(alignment: .leading, spacing: 10) {
                row("arrow.down.doc.fill", .orange, "Перетаскивание в окно",
                    "Перетащи любые файлы в окно «Конвертер», выбери нужный формат (PNG, JPG, WebP, MP4, MP3, PDF и др.) и нажми «Конвертировать».")
                row("circle.hexagongrid.fill", .teal, "Быстрое колесо при перетаскивании",
                    "Потяни файл в Finder и нажми горячую кнопку — прямо под курсором появится колесо быстрых действий.")
                row("wand.and.stars", .purple, "Умные инструменты",
                    "Встроенное сжатие файлов, удаление фона с фото, ИИ-увеличение разрешения (Real-ESRGAN) и расшифровка речи в текст.")
                row("menubar.rectangle", .blue, "Работает в фоне",
                    "Даже если закрыть окно, Конвертер остаётся в верхней строке меню (значок 🔄), где всегда можно открыть окно, настройки или эту инструкцию.")
            }

            Spacer()

            HStack {
                Text("Справка всегда доступна в меню 🔄 → «Инструкция…».")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("Понятно") { onClose() }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut(.defaultAction)
            }
        }
        .padding(20)
        .frame(width: 490, height: 390)
    }

    private func row(_ icon: String, _ color: Color, _ title: String, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon).font(.title3).foregroundStyle(color).frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.callout.weight(.semibold))
                Text(text).font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

@MainActor
final class KonverterGuideController {
    static let shared = KonverterGuideController()
    private var window: NSWindow?
    private let shownKey = "didShowKonverterGuideV1"

    func showIfFirstLaunch() {
        guard !UserDefaults.standard.bool(forKey: shownKey) else { return }
        UserDefaults.standard.set(true, forKey: shownKey)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { self.show() }
    }

    func show() {
        if window == nil {
            let view = KonverterGuideView { [weak self] in self?.window?.close() }
            let w = NSWindow(contentViewController: NSHostingController(rootView: view))
            w.title = "Конвертер — Инструкция"
            w.styleMask = [.titled, .closable]
            w.isReleasedWhenClosed = false
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.center()
        window?.makeKeyAndOrderFront(nil)
    }
}
