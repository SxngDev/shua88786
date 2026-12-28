import SwiftUI

private enum STheme {
    static let bg = Color(red: 0.025, green: 0.035, blue: 0.065)
    static let cyan = Color(red: 0.25, green: 0.88, blue: 1)
    static let blue = Color(red: 0.20, green: 0.42, blue: 1)
    static let muted = Color(red: 0.58, green: 0.67, blue: 0.77)
}
private enum Tab: String, CaseIterable {
    case home = "Home", patch = "Patch", support = "Support", wallpapers = "Wallpapers"
    var icon: String {
        switch self {
        case .home: "house.fill"
        case .patch: "square.grid.2x2.fill"
        case .support: "message.fill"
        case .wallpapers: "rectangle.stack.fill"
        }
    }
}
struct ContentView: View {
    @State private var tab: Tab = .home
    @State private var mode = "AIM"
    @State private var enabled: Set<String> = []
    @State private var selectedWallpaper = 2
    @State private var playing = false
    @State private var progress = 0.34

    var body: some View {
        ZStack {
            background
            VStack(spacing: 0) {
                header
                Group {
                    switch tab {
                    case .home: home
                    case .patch: patch
                    case .support: support
                    case .wallpapers: wallpapers
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                navigation
            }
        }
        .preferredColorScheme(.dark)
    }
    private var background: some View {
        ZStack {
            STheme.bg.ignoresSafeArea()
            RadialGradient(colors: [STheme.blue.opacity(0.24), .clear], center: .topTrailing, startRadius: 4, endRadius: 330).ignoresSafeArea()
            RadialGradient(colors: [STheme.cyan.opacity(0.10), .clear], center: .bottomLeading, startRadius: 4, endRadius: 260).ignoresSafeArea()
        }
    }
    private var header: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle().fill(RadialGradient(colors: [STheme.cyan, STheme.blue.opacity(0.25), .clear], center: .center, startRadius: 2, endRadius: 22))
                Circle().stroke(.white.opacity(0.22))
            }.frame(width: 38, height: 38).shadow(color: STheme.cyan.opacity(0.35), radius: 12)
            Text(tab.rawValue).font(.system(size: 15, weight: .semibold, design: .rounded))
            Spacer()
            HStack(spacing: 5) {
                Circle().fill(.green).frame(width: 6, height: 6)
                Text("ONLINE").font(.system(size: 9, weight: .bold)).tracking(1.2).foregroundStyle(STheme.muted)
            }
        }.padding(.horizontal, 20).padding(.top, 9).padding(.bottom, 12)
    }
    private var home: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 13) {
                HStack(spacing: 13) {
                    avatar(54)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("SHUA EXTERNAL").font(.system(size: 14, weight: .heavy, design: .rounded)).tracking(1.1)
                        Text("Developer Tools").font(.system(size: 10, weight: .medium)).foregroundStyle(STheme.cyan)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").font(.system(size: 11, weight: .bold)).foregroundStyle(STheme.muted)
                }.padding(15).glass()
                VStack(alignment: .leading, spacing: 12) {
                    label("♫  MÚSICA")
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Night Drive").font(.system(size: 13, weight: .semibold))
                            Text("SHUA EXTERNAL • Playlist").font(.system(size: 9)).foregroundStyle(STheme.muted)
                        }
                        Spacer()
                        Image(systemName: "waveform").foregroundStyle(STheme.cyan)
                    }
                    Slider(value: $progress).tint(STheme.cyan)
                    HStack {
                        Text("1:24")
                        Spacer()
                        Button { playing.toggle() } label: {
                            Image(systemName: playing ? "pause.fill" : "play.fill")
                                .font(.system(size: 15, weight: .bold)).foregroundStyle(.black)
                                .frame(width: 38, height: 38)
                                .background(LinearGradient(colors: [STheme.cyan, .white], startPoint: .topLeading, endPoint: .bottomTrailing), in: Circle())
                                .shadow(color: STheme.cyan.opacity(0.35), radius: 10)
                        }
                        Spacer()
                        Text("3:46")
                    }.font(.system(size: 9, design: .monospaced)).foregroundStyle(STheme.muted)
                }.padding(15).glass()
                VStack(alignment: .leading, spacing: 11) {
                    label("✦  EQUIPO")
                    HStack { member("@shua", "S"); member("@junior", "J") }
                    HStack { member("@tecamodz", "T"); member("@gueboxit", "G") }
                }.padding(15).glass()
                shortcut("Abrir Patch", icon: "slider.horizontal.3") { tab = .patch }
                shortcut("Support", icon: "headphones") { tab = .support }
            }.padding(.horizontal, 16).padding(.top, 5).padding(.bottom, 18)
        }
    }
    private var patch: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 13) {
                VStack(spacing: 5) {
                    Text("SHUA EXTERNAL").font(.system(size: 21, weight: .black, design: .rounded)).tracking(1.5)
                    Text("PANEL DE CONTROL").font(.system(size: 9, weight: .bold)).tracking(2.5).foregroundStyle(STheme.cyan)
                }.frame(maxWidth: .infinity).padding(.vertical, 17).glass()
                HStack(spacing: 7) {
                    ForEach(["AIM", "AIM + ANTENA", "PARCHES"], id: \.self) { item in
                        Button { withAnimation(.spring(response: 0.3)) { mode = item } } label: {
                            Text(item).font(.system(size: 9, weight: .bold)).lineLimit(1).minimumScaleFactor(0.7)
                                .frame(maxWidth: .infinity).padding(.vertical, 11)
                                .background(mode == item ? STheme.cyan.opacity(0.2) : .white.opacity(0.055), in: Capsule())
                                .overlay(Capsule().stroke(mode == item ? STheme.cyan.opacity(0.55) : .white.opacity(0.1)))
                                .foregroundStyle(mode == item ? STheme.cyan : .white.opacity(0.75))
                        }
                    }
                }
                VStack(spacing: 9) {
                    patchRow("MAGIC", "sparkles")
                    patchRow("AIM PECHO", "scope")
                    patchRow("AIM HEAD", "viewfinder")
                    patchRow("AIM DRAGH", "arrow.up.right")
                    patchRow("AIM NECK", "target")
                }
                HStack {
                    Circle().fill(STheme.cyan).frame(width: 5, height: 5)
                    Text("\(enabled.count) CONTROLES ACTIVADOS").font(.system(size: 8, weight: .bold)).tracking(1.1).foregroundStyle(STheme.muted)
                    Spacer()
                }.padding(.horizontal, 3)
                Text("DEMO VISUAL · Los interruptores solo cambian su estado en esta pantalla.")
                    .font(.system(size: 9)).foregroundStyle(STheme.muted).frame(maxWidth: .infinity, alignment: .leading)
            }.padding(.horizontal, 16).padding(.top, 5).padding(.bottom, 18)
        }
    }
    private func patchRow(_ title: String, _ icon: String) -> some View {
        let isOn = enabled.contains(title)
        return HStack(spacing: 11) {
            Image(systemName: icon).font(.system(size: 14, weight: .semibold)).foregroundStyle(STheme.cyan)
                .frame(width: 34, height: 34).background(STheme.cyan.opacity(0.10), in: Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 11, weight: .bold)).tracking(0.8)
                Text(isOn ? "ACTIVADO" : "DEMO VISUAL").font(.system(size: 8, weight: .medium)).foregroundStyle(isOn ? STheme.cyan : STheme.muted)
            }
            Spacer()
            Toggle(title, isOn: Binding(get: { enabled.contains(title) }, set: { value in
                withAnimation(.spring(response: 0.25)) {
                    if value { enabled.insert(title) } else { enabled.remove(title) }
                }
            })).labelsHidden().tint(STheme.cyan).scaleEffect(0.82)
        }.padding(.horizontal, 13).padding(.vertical, 10).glass()
    }
    private var support: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 12) {
                VStack(spacing: 9) {
                    avatar(58)
                    Text("SHUA EXTERNAL").font(.system(size: 16, weight: .black, design: .rounded)).tracking(1.3)
                    Text("PANEL DE CONTROL").font(.system(size: 9, weight: .bold)).tracking(2).foregroundStyle(STheme.cyan)
                }.frame(maxWidth: .infinity).padding(.vertical, 18).glass()
                info("ACCOUNT", [("Application", "SHUA EXTERNAL"), ("License", "Demo interface"), ("Status", "Ready")])
                info("COMPATIBILITY", [("Platform", "iOS / iPhone"), ("Interface", "SwiftUI"), ("Version", "1.0.0"), ("Build", "001")])
                VStack(alignment: .leading, spacing: 10) {
                    label("✦  NEED HELP?")
                    Text("Gracias por usar SHUA EXTERNAL. Esta versión es una demostración visual de la interfaz.")
                        .font(.system(size: 11)).foregroundStyle(STheme.muted)
                    Label("Centro de soporte", systemImage: "headphones").font(.system(size: 11, weight: .semibold)).foregroundStyle(STheme.cyan)
                }.padding(15).glass()
            }.padding(.horizontal, 16).padding(.top, 5).padding(.bottom, 18)
        }
    }
    private func info(_ title: String, _ rows: [(String, String)]) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            label(title)
            ForEach(rows.indices, id: \.self) { i in
                HStack {
                    Text(rows[i].0).foregroundStyle(STheme.muted)
                    Spacer()
                    Text(rows[i].1).foregroundStyle(rows[i].0 == "Status" ? .green : .white.opacity(0.9))
                }.font(.system(size: 10, weight: .medium))
            }
        }.padding(15).glass()
    }
    private var wallpapers: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("FONDOS DE VIDEO").font(.system(size: 13, weight: .heavy, design: .rounded)).foregroundStyle(STheme.cyan)
                    Text("Elige un fondo para la vista previa de la aplicación.").font(.system(size: 10)).foregroundStyle(STheme.muted)
                }
                ForEach(0..<5, id: \.self) { i in
                    wallpaperCard(i).onTapGesture { withAnimation(.spring(response: 0.35)) { selectedWallpaper = i } }
                }
            }.padding(.horizontal, 16).padding(.top, 7).padding(.bottom, 18)
        }
    }
    private func wallpaperCard(_ i: Int) -> some View {
        let names = ["MIDNIGHT FOREST", "DARK VOID", "BLUE AURA", "CITY LIGHTS", "DUAL ENERGY"]
        let symbols = ["moon.stars.fill", "circle.lefthalf.filled", "sparkles", "building.2.crop.circle", "bolt.fill"]
        let palettes: [[Color]] = [
            [Color(red: 0.02, green: 0.12, blue: 0.19), Color(red: 0.04, green: 0.22, blue: 0.30), .black],
            [.black, Color(red: 0.08, green: 0.09, blue: 0.16)],
            [Color(red: 0.02, green: 0.18, blue: 0.48), Color(red: 0.15, green: 0.55, blue: 0.85), .black],
            [Color(red: 0.03, green: 0.12, blue: 0.22), Color(red: 0.08, green: 0.35, blue: 0.45), .black],
            [Color(red: 0.18, green: 0.18, blue: 0.28), Color(red: 0.05, green: 0.40, blue: 0.65), .black]
        ]
        return ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: palettes[i], startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(systemName: symbols[i]).font(.system(size: 42, weight: .ultraLight)).foregroundStyle(.white.opacity(0.55)).frame(maxWidth: .infinity, maxHeight: .infinity)
            HStack {
                Text(names[i]).font(.system(size: 9, weight: .heavy)).tracking(1.3)
                Spacer()
                if selectedWallpaper == i {
                    Text("ACTIVO").font(.system(size: 8, weight: .heavy)).foregroundStyle(.black).padding(.horizontal, 9).padding(.vertical, 5).background(STheme.cyan, in: Capsule())
                } else { Image(systemName: "plus.circle").foregroundStyle(.white.opacity(0.8)) }
            }.padding(13)
        }.frame(height: 112).clipShape(RoundedRectangle(cornerRadius: 17))
            .overlay(RoundedRectangle(cornerRadius: 17).stroke(selectedWallpaper == i ? STheme.cyan : .white.opacity(0.14), lineWidth: selectedWallpaper == i ? 1.4 : 0.8))
            .shadow(color: selectedWallpaper == i ? STheme.cyan.opacity(0.17) : .clear, radius: 12)
    }
    private func member(_ name: String, _ initial: String) -> some View {
        HStack(spacing: 8) {
            Circle().fill(LinearGradient(colors: [STheme.blue, STheme.cyan.opacity(0.45)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 27, height: 27).overlay(Text(initial).font(.system(size: 10, weight: .bold)))
            Text(name).font(.system(size: 10, weight: .medium))
            Spacer(minLength: 0)
        }.padding(9).frame(maxWidth: .infinity).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 12))
    }
    private func avatar(_ size: CGFloat) -> some View {
        ZStack {
            Circle().fill(LinearGradient(colors: [STheme.blue, STheme.cyan.opacity(0.65), .black], startPoint: .topLeading, endPoint: .bottomTrailing))
            Circle().stroke(.white.opacity(0.7), lineWidth: 1)
            Image(systemName: "person.fill").font(.system(size: size * 0.43)).foregroundStyle(.white.opacity(0.9))
        }.frame(width: size, height: size).shadow(color: STheme.cyan.opacity(0.25), radius: 9)
    }
    private func label(_ value: String) -> some View {
        Text(value).font(.system(size: 9, weight: .heavy)).tracking(1.2).foregroundStyle(STheme.cyan)
    }
    private func shortcut(_ title: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon).foregroundStyle(STheme.cyan)
                Text(title).font(.system(size: 11, weight: .semibold))
                Spacer()
                Image(systemName: "chevron.right").font(.system(size: 9, weight: .bold)).foregroundStyle(STheme.muted)
            }.padding(14).glass()
        }.buttonStyle(.plain)
    }
    private var navigation: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { item in
                Button { withAnimation(.spring(response: 0.32, dampingFraction: 0.82)) { tab = item } } label: {
                    VStack(spacing: 5) {
                        Image(systemName: item.icon).font(.system(size: 15, weight: .semibold))
                        Text(item.rawValue).font(.system(size: 8, weight: .semibold))
                    }.foregroundStyle(tab == item ? STheme.cyan : STheme.muted)
                        .frame(maxWidth: .infinity).padding(.vertical, 11)
                        .background {
                            if tab == item {
                                RoundedRectangle(cornerRadius: 13).fill(STheme.cyan.opacity(0.10)).shadow(color: STheme.cyan.opacity(0.12), radius: 10)
                            }
                        }
                }.buttonStyle(.plain)
            }
        }.padding(.horizontal, 9).padding(.top, 7).padding(.bottom, 7)
            .background(.ultraThinMaterial)
            .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.08)).frame(height: 1) }
    }
}
private extension View {
    func glass() -> some View {
        background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(.white.opacity(0.12), lineWidth: 0.8))
            .shadow(color: .black.opacity(0.18), radius: 12, y: 5)
    }
}