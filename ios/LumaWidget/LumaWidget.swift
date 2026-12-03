// Petaly home-screen widget (DESIGN.md 33). The app writes today's and the
// next days' texts, already translated, into the shared App Group
// ("luma_widget"); this widget shows the entry for the current day and
// moves to the next one at midnight.

import SwiftUI
import WidgetKit

private let appGroup = "group.com.petaly.cycle.tracker"
private let dataKey = "luma_widget"

struct DayText: Decodable {
    let d: String
    let t: String
    let s: String
    let n: String
    let e: String
}

struct Feed: Decodable {
    let days: [DayText]
    let empty: String
    let stale: String
}

struct LumaEntry: TimelineEntry {
    let date: Date
    let day: DayText?
    let message: String
}

private func loadFeed() -> Feed? {
    guard let raw = UserDefaults(suiteName: appGroup)?.string(forKey: dataKey),
          let data = raw.data(using: .utf8) else { return nil }
    return try? JSONDecoder().decode(Feed.self, from: data)
}

private let keyFormat: DateFormatter = {
    let f = DateFormatter()
    f.calendar = Calendar(identifier: .gregorian)
    f.locale = Locale(identifier: "en_US_POSIX")
    f.dateFormat = "yyyy-MM-dd"
    return f
}()

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> LumaEntry {
        LumaEntry(
            date: Date(),
            day: DayText(d: "", t: "Day 14", s: "Ovulation", n: "Period in 14 days", e: ""),
            message: "Petaly"
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (LumaEntry) -> Void) {
        completion(entries().first ?? placeholder(in: context))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LumaEntry>) -> Void) {
        let list = entries()
        let cal = Calendar.current
        let tomorrow = cal.startOfDay(for: cal.date(byAdding: .day, value: 1, to: Date())!)
        let refresh = list.last.map { cal.date(byAdding: .day, value: 1, to: $0.date)! } ?? tomorrow
        completion(Timeline(entries: list, policy: .after(refresh)))
    }

    /// One entry per day from today; after the last known day, the
    /// "open Petaly" message.
    private func entries() -> [LumaEntry] {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        guard let feed = loadFeed() else {
            return [LumaEntry(date: Date(), day: nil, message: "Petaly")]
        }
        var out: [LumaEntry] = []
        for day in feed.days {
            guard let date = keyFormat.date(from: day.d), date >= today else { continue }
            out.append(LumaEntry(date: date == today ? Date() : date, day: day, message: ""))
        }
        let message = feed.days.isEmpty ? feed.empty : feed.stale
        let after = out.last.map { cal.date(byAdding: .day, value: 1, to: cal.startOfDay(for: $0.date))! } ?? Date()
        out.append(LumaEntry(date: after, day: nil, message: message))
        return out
    }
}

private let wine = Color(red: 0.478, green: 0.180, blue: 0.322)
private let rose = Color(red: 0.878, green: 0.478, blue: 0.596)
private let blush = Color(red: 0.976, green: 0.863, blue: 0.898)

struct LumaWidgetView: View {
    var entry: LumaEntry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("Petaly")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .tracking(1.6)
                    .foregroundColor(blush)
                Spacer()
                if let e = entry.day?.e, !e.isEmpty {
                    Text(e).font(.system(size: family == .systemSmall ? 26 : 34))
                }
            }
            Spacer(minLength: 0)
            if let day = entry.day {
                Text(day.t)
                    .font(.system(size: family == .systemSmall ? 26 : 32, weight: .bold, design: .serif))
                    .foregroundColor(.white)
                    .minimumScaleFactor(0.6)
                    .lineLimit(2)
                if !day.s.isEmpty {
                    Text(day.s)
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(blush)
                        .lineLimit(2)
                        .minimumScaleFactor(0.85)
                }
                if !day.n.isEmpty {
                    Text(day.n)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                }
            } else {
                Text(entry.message)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .lineLimit(3)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .widgetBackground(
            LinearGradient(colors: [wine, rose], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
    }
}

extension View {
    /// iOS 17 wants the background in containerBackground.
    @ViewBuilder
    func widgetBackground<B: View>(_ background: B) -> some View {
        if #available(iOSApplicationExtension 17.0, *) {
            containerBackground(for: .widget) { background }
        } else {
            padding().background(background)
        }
    }
}

@main
struct LumaWidget: Widget {
    let kind = "LumaWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            LumaWidgetView(entry: entry)
        }
        .configurationDisplayName("Petaly")
        .description(NSLocalizedString("widget.description", comment: ""))
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
