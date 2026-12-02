import Foundation
import SwiftUI

enum WidgetSize: String, Hashable, CaseIterable {
  case small, medium, large

  var cols: Int {
    switch self {
    case .small: return 2
    case .medium: return 4
    case .large: return 4
    }
  }

  var rows: Int {
    switch self {
    case .small: return 2
    case .medium: return 2
    case .large: return 4
    }
  }
}

enum WidgetKind: Hashable {
  case surfSpot
  case retro

  var label: String {
    switch self {
    case .surfSpot: return "Sleep"
    case .retro: return "Days Until"
    }
  }

  var rimTint: Color {
    switch self {
    case .surfSpot: return Color(red: 0.30, green: 0.95, blue: 0.85)
    case .retro: return .white
    }
  }

  var absorbedIcon: IconKind? {
    switch self {
    case .surfSpot: return .mela
    case .retro: return .retro
    }
  }
}

extension WidgetSize {
  var visualHeightInCellWidths: Int {
    switch self {
    case .small, .medium: return 2
    case .large: return 4
    }
  }
}

struct WidgetItem: Identifiable, Hashable {
  var id = UUID()
  var size: WidgetSize
  var kind: WidgetKind = .surfSpot
}

enum StackSampleKind: Hashable {
  case habit
  case photo(GlassPhoto)

  var label: String {
    switch self {
    case .habit: return "Habits"
    case .photo: return "Glass Photos"
    }
  }
}

struct StackSample: Identifiable, Hashable {
  var id = UUID()
  var hue: Double
  var kind: StackSampleKind

  var color: Color {
    Color(hue: hue, saturation: 0.7, brightness: 0.9)
  }

  var photo: GlassPhoto? {
    if case .photo(let p) = kind { return p }
    return nil
  }
}

enum HomeItem: Identifiable, Hashable {
  case app(AppItem)
  case widget(WidgetItem)

  var id: UUID {
    switch self {
    case .app(let a): return a.id
    case .widget(let w): return w.id
    }
  }

  var widthCells: Int {
    switch self {
    case .app: return 1
    case .widget(let w): return w.size.cols
    }
  }

  var heightCells: Int {
    switch self {
    case .app: return 1
    case .widget(let w): return w.size.rows
    }
  }
}

struct PlacedItem: Identifiable {
  var id: UUID { item.id }
  var item: HomeItem
  var col: Int
  var row: Int
}

struct GridPage: Identifiable {
  var id: Int
  var items: [PlacedItem]
}

struct AppSlot: Identifiable, Hashable {
  var id: UUID { app.id }
  var app: AppItem
  var col: Int
  var row: Int

  static func defaultSlots() -> [AppSlot] {
    AppItem.grid.enumerated().map { i, app in
      AppSlot(app: app, col: i % HomeLayout.columns, row: i / HomeLayout.columns)
    }
  }
}

struct WidgetSlot: Identifiable, Hashable {
  var id: UUID { widget.id }
  var widget: WidgetItem
  var col: Int
  var row: Int
}

enum HomeLayout {
  static let columns = 4

  static func place(appSlots: [AppSlot], widgetSlots: [WidgetSlot], extraRowsForKind: WidgetKind? = nil, extraRows: Int = 0) -> [PlacedItem] {
    func key(_ c: Int, _ r: Int) -> Int { r * columns + c }
    var occupied = Set<Int>()
    for ws in widgetSlots {
      let bonus = (ws.widget.kind == extraRowsForKind) ? extraRows : 0
      for rr in ws.row..<(ws.row + ws.widget.size.rows + bonus) {
        for cc in ws.col..<(ws.col + ws.widget.size.cols) {
          occupied.insert(key(cc, rr))
        }
      }
    }

    var result: [PlacedItem] = []
    for ws in widgetSlots {
      result.append(PlacedItem(item: .widget(ws.widget), col: ws.col, row: ws.row))
    }

    var displaced: [AppSlot] = []
    for s in appSlots {
      if occupied.contains(key(s.col, s.row)) {
        displaced.append(s)
      } else {
        occupied.insert(key(s.col, s.row))
        result.append(PlacedItem(item: .app(s.app), col: s.col, row: s.row))
      }
    }

    var cursor = 0
    for s in displaced {
      while occupied.contains(cursor) { cursor += 1 }
      let col = cursor % columns
      let row = cursor / columns
      occupied.insert(cursor)
      result.append(PlacedItem(item: .app(s.app), col: col, row: row))
      cursor += 1
    }

    return result
  }

  static func rowCount(_ placed: [PlacedItem]) -> Int {
    placed.map { $0.row + $0.item.heightCells }.max() ?? 0
  }
}
