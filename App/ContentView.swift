import SwiftUI
import UIKit

struct ContentView: View {
  @State private var appSlots: [AppSlot] = AppSlot.defaultSlots()
  @State private var widgetSlots: [WidgetSlot] = []
  @State private var dockApps: [AppItem] = AppItem.dock
  @State private var isEditing = false
  @State private var showTuner: Bool = false
  @State private var safeAreaTop: Double = 0
  @State private var showsHoldHint: Bool = false
  @State private var searchPillFrame: CGRect = .zero
  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  @AppStorage("wiggleAmount") private var wiggleAmount: Double = 2.5
  @AppStorage("wigglePeriod") private var wigglePeriod: Double = 0.18
  @AppStorage("previewWiggle") private var previewWiggle: Bool = false

  @AppStorage("iconSize") private var iconSize: Double = 69
  @AppStorage("iconCorner") private var iconCorner: Double = 13.4
  @AppStorage("cellWidth") private var cellWidth: Double = 60.5
  @AppStorage("cellHeight") private var cellHeight: Double = 78.5
  @AppStorage("colSpacing") private var colSpacing: Double = 36.63
  @AppStorage("rowSpacing") private var rowSpacing: Double = 26.07
  @AppStorage("gridTopPadding") private var gridTopPadding: Double = 27
  @AppStorage("gridHPadding") private var gridHPadding: Double = 22.5
  @AppStorage("labelSize") private var labelSize: Double = 12
  @AppStorage("labelGap") private var labelGap: Double = 5
  @AppStorage("iconShadow") private var iconShadow: Bool = false
  @AppStorage("dockCorner") private var dockCorner: Double = 38
  @AppStorage("dockOuterHPadding") private var dockOuterHPadding: Double = 17
  @AppStorage("dockOuterTopPadding") private var dockOuterTopPadding: Double = 20
  @AppStorage("dockOuterBottomPadding") private var dockOuterBottomPadding: Double = 16
  @AppStorage("dockInnerHPadding") private var dockInnerHPadding: Double = 19
  @AppStorage("dockInnerTopPadding") private var dockInnerTopPadding: Double = 20
  @AppStorage("dockInnerBottomPadding") private var dockInnerBottomPadding: Double = 19
  @AppStorage("dockIconSpacing") private var dockIconSpacing: Double = 24
  @AppStorage("dockYOffset") private var dockYOffset: Double = 32
  @AppStorage("searchWidth") private var searchWidth: Double = 77
  @AppStorage("searchHeight") private var searchHeight: Double = 30
  @AppStorage("searchBottomGap") private var searchBottomGap: Double = 0

  @AppStorage("reflowDuration") private var reflowDuration: Double = 0.5
  @AppStorage("reflowBounce") private var reflowBounce: Double = 0.25
  @AppStorage("morphScale") private var morphScale: Double = 0.55
  @AppStorage("morphBlur") private var morphBlur: Double = 18

  @AppStorage("rippleBoost") private var rippleBoost: Double = 0.16
  @AppStorage("rippleStagger") private var rippleStagger: Double = 0.09
  @AppStorage("rippleDecay") private var rippleDecay: Double = 0.18
  @AppStorage("rippleDuration") private var rippleSettle: Double = 0.7
  @AppStorage("rippleBounce") private var rippleBounce: Double = 0.35
  @AppStorage("rippleLift") private var rippleLift: Double = 7
  @AppStorage("rippleRise") private var rippleRise: Double = 0.22
  @AppStorage("rippleSubtleApplied") private var rippleSubtleApplied: Bool = false

  @AppStorage("stackAppearDuration") private var stackAppearDuration: Double = 0.4
  @AppStorage("stackAppearBounce") private var stackAppearBounce: Double = 0.0
  @AppStorage("stackAppearScale") private var stackAppearScale: Double = 1.35
  @AppStorage("stackAppearDelay") private var stackAppearDelay: Double = 0.05
  @AppStorage("stackAppearBlur") private var stackAppearBlur: Double = 14
  @AppStorage("stackAppearV2Applied") private var stackAppearV2Applied: Bool = false
  @AppStorage("stackAppearV3Applied") private var stackAppearV3Applied: Bool = false
  @AppStorage("addTuneV1Applied") private var addTuneV1Applied: Bool = false
  @AppStorage("choreoV1Applied") private var choreoV1Applied: Bool = false
  @AppStorage("stackPushDepth") private var stackPushDepth: Double = 0.07
  @AppStorage("stackDotsOffset") private var stackDotsOffset: Double = 14
  @AppStorage("stackHaloInset") private var stackHaloInset: Double = 3
  @AppStorage("stackHaloWidth") private var stackHaloWidth: Double = 0.7
  @AppStorage("widgetCorner") private var widgetCorner: Double = 28

  @AppStorage("wpSkyR") private var wpSkyR: Double = 0.32
  @AppStorage("wpSkyG") private var wpSkyG: Double = 0.48
  @AppStorage("wpSkyB") private var wpSkyB: Double = 0.95
  @AppStorage("wpPeachR") private var wpPeachR: Double = 0.99
  @AppStorage("wpPeachG") private var wpPeachG: Double = 0.76
  @AppStorage("wpPeachB") private var wpPeachB: Double = 0.66
  @AppStorage("wpDuneR") private var wpDuneR: Double = 0.94
  @AppStorage("wpDuneG") private var wpDuneG: Double = 0.28
  @AppStorage("wpDuneB") private var wpDuneB: Double = 0.18
  @AppStorage("wpShadowR") private var wpShadowR: Double = 0.55
  @AppStorage("wpShadowG") private var wpShadowG: Double = 0.14
  @AppStorage("wpShadowB") private var wpShadowB: Double = 0.14
  @AppStorage("wpHorizonY") private var wpHorizonY: Double = 0.32
  @AppStorage("wpDuneTopY") private var wpDuneTopY: Double = 0.44
  @AppStorage("wpCreaseX") private var wpCreaseX: Double = 0.46
  @AppStorage("wpCreaseY") private var wpCreaseY: Double = 0.58
  @AppStorage("wpRidgeX") private var wpRidgeX: Double = 0.66
  @AppStorage("wpRidgeY") private var wpRidgeY: Double = 0.50
  @AppStorage("wpHueRotate") private var wpHueRotate: Double = 0
  @AppStorage("wpBrightness") private var wpBrightness: Double = 0
  @AppStorage("wpSaturation") private var wpSaturation: Double = 1
  @AppStorage("wpAnimSpeed") private var wpAnimSpeed: Double = 0.35
  @AppStorage("wpAnimAmpX") private var wpAnimAmpX: Double = 0.06
  @AppStorage("wpAnimAmpY") private var wpAnimAmpY: Double = 0.04
  @AppStorage("wpAnimHue") private var wpAnimHue: Double = 6
  @AppStorage("wpAnimColorMix") private var wpAnimColorMix: Double = 0.10
  @AppStorage("wpAnimEnabled") private var wpAnimEnabled: Bool = true
  @AppStorage("wpBlur") private var wpBlur: Double = 0
  @AppStorage("wpDuneBlur") private var wpDuneBlur: Double = 60
  @AppStorage("wpDuneBlurStart") private var wpDuneBlurStart: Double = 0.30
  @AppStorage("wpDuneBlurEnd") private var wpDuneBlurEnd: Double = 0.55
  @AppStorage("wpBlobEnabled") private var wpBlobEnabled: Bool = true
  @AppStorage("wpBlobX") private var wpBlobX: Double = 0.5
  @AppStorage("wpBlobY") private var wpBlobY: Double = 0.88
  @AppStorage("wpBlobSize") private var wpBlobSize: Double = 280
  @AppStorage("wpBlobBlur") private var wpBlobBlur: Double = 30
  @AppStorage("wpBlobOpacity") private var wpBlobOpacity: Double = 0.85
  @AppStorage("wpBlobR") private var wpBlobR: Double = 1.0
  @AppStorage("wpBlobG") private var wpBlobG: Double = 0.85
  @AppStorage("wpBlobB") private var wpBlobB: Double = 0.55
  @AppStorage("wpBlobDriftX") private var wpBlobDriftX: Double = 0.08
  @AppStorage("wpBlobDriftY") private var wpBlobDriftY: Double = 0.03

  @AppStorage("tunerWidget") private var tunerWidget: String = "general"

  @AppStorage("tasksHPad") private var tasksHPad: Double = 14
  @AppStorage("tasksVPad") private var tasksVPad: Double = 13

  @AppStorage("surfC1R") private var surfC1R: Double = 0.36
  @AppStorage("surfC1G") private var surfC1G: Double = 0.74
  @AppStorage("surfC1B") private var surfC1B: Double = 1.00
  @AppStorage("surfC2R") private var surfC2R: Double = 0.18
  @AppStorage("surfC2G") private var surfC2G: Double = 0.50
  @AppStorage("surfC2B") private var surfC2B: Double = 0.94
  @AppStorage("surfC3R") private var surfC3R: Double = 0.05
  @AppStorage("surfC3G") private var surfC3G: Double = 0.24
  @AppStorage("surfC3B") private var surfC3B: Double = 0.62
  @AppStorage("surfHPad") private var surfHPad: Double = 14
  @AppStorage("surfVPad") private var surfVPad: Double = 14

  @AppStorage("habitsC1R") private var habitsC1R: Double = 0.32
  @AppStorage("habitsC1G") private var habitsC1G: Double = 0.78
  @AppStorage("habitsC1B") private var habitsC1B: Double = 0.40
  @AppStorage("habitsC2R") private var habitsC2R: Double = 0.05
  @AppStorage("habitsC2G") private var habitsC2G: Double = 0.40
  @AppStorage("habitsC2B") private var habitsC2B: Double = 0.20
  @AppStorage("habitsHPad") private var habitsHPad: Double = 14
  @AppStorage("habitsVPad") private var habitsVPad: Double = 14

  @AppStorage("photosHPad") private var photosHPad: Double = 20
  @AppStorage("photosVPad") private var photosVPad: Double = 20
  @AppStorage("photosOverlay") private var photosOverlay: Double = 0.55

  @AppStorage("editBarOffsetY") private var editBarOffsetY: Double = 0
  @AppStorage("editButtonInset") private var editButtonInset: Double = 77

  @AppStorage("searchGlassClear") private var searchGlassClear: Bool = true
  @AppStorage("searchDark") private var searchDark: Bool = false
  @AppStorage("dockGlassClear") private var dockGlassClear: Bool = true
  @AppStorage("dockDark") private var dockDark: Bool = false
  @AppStorage("lightGlassV1Applied") private var lightGlassV1Applied: Bool = false
  @AppStorage("reflowBounceV1Applied") private var reflowBounceV1Applied: Bool = false
  @AppStorage("sleepThemeV1Applied") private var sleepThemeV1Applied: Bool = false
  @AppStorage("sequenceInitialWiggle") private var sequenceInitialWiggle: Double = 1.4
  @AppStorage("sequenceRampDelay") private var sequenceRampDelay: Double = 2.0
  @AppStorage("sequenceRampDuration") private var sequenceRampDuration: Double = 1.1
  @AppStorage("sequenceRampCurve") private var sequenceRampCurve: String = "easeIn"
  @AppStorage("sequencePeakWiggle") private var sequencePeakWiggle: Double = 4.5
  @AppStorage("sequenceRetroDelay") private var sequenceRetroDelay: Double = 2.0
  @AppStorage("sequenceRetroDuration") private var sequenceRetroDuration: Double = 1.0
  @AppStorage("sequenceRetroBounce") private var sequenceRetroBounce: Double = 0.42
  @AppStorage("sequenceSettleDuration") private var sequenceSettleDuration: Double = 1.4
  @AppStorage("sequenceSettleCurve") private var sequenceSettleCurve: String = "easeInOut"
  @AppStorage("sequenceSettledWiggle") private var sequenceSettledWiggle: Double = 0.3
  @AppStorage("sequenceFlipDelay") private var sequenceFlipDelay: Double = 1.5
  @AppStorage("sequenceSurfDelay") private var sequenceSurfDelay: Double = 0.8
  @AppStorage("sequenceSleepDelay") private var sequenceSleepDelay: Double = 1.0
  @AppStorage("sequenceSleepCurve") private var sequenceSleepCurve: String = "snappy"
  @AppStorage("sequenceStackOneDelay") private var sequenceStackOneDelay: Double = 1.0
  @AppStorage("sequenceHabitTapDelay") private var sequenceHabitTapDelay: Double = 0.9
  @AppStorage("sequenceStackTwoDelay") private var sequenceStackTwoDelay: Double = 0.9
  @AppStorage("sequenceDotsDelay") private var sequenceDotsDelay: Double = 0.95
  @AppStorage("sequenceDotsDuration") private var sequenceDotsDuration: Double = 0.575
  @AppStorage("sequenceExpandDelay") private var sequenceExpandDelay: Double = 0.95
  @AppStorage("sequenceExpandSettleDuration") private var sequenceExpandSettleDuration: Double = 1.04
  @AppStorage("sequenceEndDelay") private var sequenceEndDelay: Double = 1.7

  @State private var stackPushScale: Double = 1.0
  @State private var surfExpandScale: Double = 1.0
  @State private var sleepEntryIndex: Int = 0
  @State private var habitTapTrigger: Int = 0
  @State private var rippleAmplitude: Double = 1.0
  @State private var stackRimPulse: Double = 0
  @State private var grabberDrag: Double = 0
  @State private var grabberDragging: Bool = false
  @State private var grabberExtraRows: Int = 0
  @State private var photoExpandBlur: Double = 0
  @State private var sequenceTasks: [DispatchWorkItem] = []
  @State private var stackDotsFaded: Bool = false
  @State private var retroCompleteTrigger: Int = 0
  @State private var retroFlipTrigger: Int = 0

  @State private var rippleTrigger: UUID? = nil
  @State private var rippleOrigin: CGPoint = .zero
  @State private var stackSamples: [StackSample] = []

  private var placedItems: [PlacedItem] {
    let absorbed = Set(widgetSlots.compactMap { $0.widget.kind.absorbedIcon })
    let visibleSlots = appSlots.filter { !absorbed.contains($0.app.kind) }
    return HomeLayout.place(
      appSlots: visibleSlots,
      widgetSlots: widgetSlots,
      extraRowsForKind: grabberExtraRows > 0 ? .surfSpot : nil,
      extraRows: grabberExtraRows
    )
  }
  private var reflowAnimation: Animation {
    .spring(duration: reflowDuration, bounce: reflowBounce)
  }

  private var iconMorphTransition: AnyTransition {
    .scale(scale: morphScale)
      .combined(with: .opacity)
      .combined(with: .modifier(
        active: BlurTransitionModifier(radius: morphBlur),
        identity: BlurTransitionModifier(radius: 0)
      ))
  }

  private var appSlideTransition: AnyTransition {
    .asymmetric(
      insertion: .identity,
      removal: .modifier(
        active: AppSlideOutModifier(progress: 1),
        identity: AppSlideOutModifier(progress: 0)
      )
    )
    .animation(.easeIn(duration: 0.63))
  }

  private static let absorbableIconKinds: Set<IconKind> = {
    var set = Set<IconKind>()
    for kind in [WidgetKind.surfSpot, .retro] {
      if let icon = kind.absorbedIcon { set.insert(icon) }
    }
    return set
  }()

  private func transition(for item: HomeItem) -> AnyTransition {
    switch item {
    case .app(let app):
      if Self.absorbableIconKinds.contains(app.kind) {
        return iconMorphTransition
      }
      return appSlideTransition
    case .widget: return iconMorphTransition
    }
  }

  private var gridRowCount: Int { HomeLayout.rowCount(placedItems) }

  private var wiggleActive: Bool {
    isEditing || previewWiggle
  }

  private var gridContentWidth: Double {
    Double(HomeLayout.columns) * cellWidth + Double(HomeLayout.columns - 1) * colSpacing
  }

  private static let maxRowsPerPage: Int = 6

  private var pageContentHeight: Double {
    let lastRowNeed = max(cellHeight, iconSize + labelGap + labelSize * 1.4)
    return Double(Self.maxRowsPerPage - 1) * (cellHeight + rowSpacing) + lastRowNeed
  }

  private var pageGroups: [GridPage] {
    let placed = placedItems
    let grouped = Dictionary(grouping: placed) { $0.row / Self.maxRowsPerPage }
    let maxPage = grouped.keys.max() ?? 0
    return (0...maxPage).map { GridPage(id: $0, items: grouped[$0] ?? []) }
  }

  var body: some View {
    VStack(spacing: 0) {
      ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 0) {
          ForEach(pageGroups) { page in
            pageGrid(page)
              .containerRelativeFrame(.horizontal)
          }
        }
        .scrollTargetLayout()
      }
      .scrollTargetBehavior(.paging)
      .frame(height: pageContentHeight + gridTopPadding + 16)

      Spacer(minLength: 0)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .onGeometryChange(for: Double.self) { $0.frame(in: .global).minY } action: { safeAreaTop = $0 }
    .overlay(alignment: .bottom) {
      VStack(spacing: 0) {
        searchPill
          .onGeometryChange(for: CGRect.self) { $0.frame(in: .global) } action: { searchPillFrame = $0 }
          .padding(.bottom, searchBottomGap)
        dockOuter
      }
      .offset(y: dockYOffset)
    }
    .background { Wallpaper() }
    .background {
      TwoFingerTapGestureBridge {
        showTuner = true
      }
    }
    .overlay {
      GeometryReader { _ in
        ZStack {
          if showsHoldHint && searchPillFrame != .zero {
            holdHint
              .transition(
                .opacity
                  .combined(with: .scale(scale: 0.92))
                  .combined(with: .modifier(
                    active: BlurTransitionModifier(radius: 8),
                    identity: BlurTransitionModifier(radius: 0)
                  ))
              )
          }
        }
        .position(x: searchPillFrame.midX, y: holdHintCenterY)
      }
      .ignoresSafeArea()
    }
    .overlay {
      GeometryReader { proxy in
        editTopBar(width: proxy.size.width)
          .position(
            x: proxy.size.width / 2,
            y: Self.editBarCenterY(safeTop: safeAreaTop) + editBarOffsetY
          )
      }
      .ignoresSafeArea()
    }
    .sheet(isPresented: $showTuner) {
      tunerPanel
        .presentationDetents([.height(280), .medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(.ultraThinMaterial)
    }
    .statusBarHidden(isEditing)
    .contentShape(Rectangle())
    .onAppear {
      if !stackAppearV2Applied {
        stackAppearScale = 1.35
        stackAppearBounce = 0.0
        stackAppearDuration = 0.4
        stackAppearV2Applied = true
      }
      if !stackAppearV3Applied {
        stackAppearScale = 1.35
        stackAppearV3Applied = true
      }
      if !rippleSubtleApplied {
        rippleBoost = 0.16
        rippleStagger = 0.09
        rippleDecay = 0.18
        rippleSettle = 0.7
        rippleBounce = 0.35
        rippleLift = 7
        rippleRise = 0.22
        rippleSubtleApplied = true
      }
      if !addTuneV1Applied {
        rippleBoost = 0.192
        rippleLift = 8.4
        reflowDuration = 0.575
        stackAppearDuration = 0.55
        stackAppearBounce = 0.4
        stackAppearScale = 1.15
        stackAppearBlur = 10
        addTuneV1Applied = true
      }
      if !lightGlassV1Applied {
        searchDark = false
        dockDark = false
        dockGlassClear = true
        searchGlassClear = true
        lightGlassV1Applied = true
      }
      if !choreoV1Applied {
        reflowDuration = 0.661
        stackAppearDuration = 0.63
        rippleSettle = 0.805
        rippleRise = 0.253
        choreoV1Applied = true
      }
      if !reflowBounceV1Applied {
        reflowBounce = 0.42
        reflowBounceV1Applied = true
      }
      if !sleepThemeV1Applied {
        surfC1R = 0.04; surfC1G = 0.10; surfC1B = 0.24
        surfC2R = 0.03; surfC2G = 0.08; surfC2B = 0.18
        surfC3R = 0.02; surfC3G = 0.05; surfC3B = 0.12
        sleepThemeV1Applied = true
      }
      withAnimation(.smooth(duration: 0.6).delay(0.8)) {
        showsHoldHint = true
      }
    }
    .onTapGesture {
      if isEditing { exitEditMode() }
    }
    .onLongPressGesture(minimumDuration: 0.6) {
      if !isEditing { enterEditMode() }
    }
    .animation(.snappy, value: isEditing)
    .animation(.snappy, value: showTuner)
    .preferredColorScheme(.dark)
  }

  private func pageGrid(_ page: GridPage) -> some View {
    let rowOffset = page.id * Self.maxRowsPerPage
    return VStack(spacing: 0) {
      ZStack(alignment: .topLeading) {
        ForEach(page.items) { placed in
          itemView(placed)
            .modifier(RippleModifier(
              trigger: rippleTrigger,
              distance: rippleDistance(for: placed),
              stagger: rippleStagger,
              peak: ripplePeak(for: placed),
              lift: rippleLiftAmount(for: placed),
              rise: rippleRise,
              duration: rippleSettle,
              bounce: rippleBounce
            ))
            .transition(transition(for: placed.item))
            .offset(
              x: Double(placed.col) * (cellWidth + colSpacing),
              y: Double(placed.row - rowOffset) * (cellHeight + rowSpacing)
            )
        }
      }
      .frame(width: gridContentWidth, height: pageContentHeight, alignment: .topLeading)
      .padding(.horizontal, gridHPadding)
      .padding(.top, gridTopPadding)
      Spacer(minLength: 0)
    }
  }

  @ViewBuilder
  private func itemView(_ placed: PlacedItem) -> some View {
    let w = Double(placed.item.widthCells) * cellWidth + Double(placed.item.widthCells - 1) * colSpacing
    let h = Double(placed.item.heightCells) * cellHeight + Double(placed.item.heightCells - 1) * rowSpacing

    switch placed.item {
    case .app(let app):
      AppIconView(
        item: app,
        isEditing: isEditing,
        wiggleAmount: wiggleAmount,
        size: iconSize,
        cornerRadius: iconCorner,
        labelSize: labelSize,
        labelGap: labelGap,
        iconShadow: iconShadow,
        isWiggleActive: wiggleActive,
        wigglePeriod: wigglePeriod
      )
      .frame(width: w, height: h, alignment: .top)
      .onLongPressGesture(minimumDuration: 0.5) { enterEditMode() }
    case .widget(let widget):
      let widthRaw = Double(widget.size.cols - 1) * (cellWidth + colSpacing) + iconSize
      let heightRaw = Double(widget.size.rows - 1) * (cellHeight + rowSpacing) + iconSize
      let isSquare = widget.size.cols == widget.size.visualHeightInCellWidths
      let pitchExtra = max(0, (cellHeight + rowSpacing) - (cellWidth + colSpacing))
      let visualW = widthRaw + pitchExtra
      let baseH = isSquare ? visualW : heightRaw
      let xShift = (cellWidth - iconSize) / 2 - (visualW - widthRaw) / 2
      let labelSpacing = labelGap
      let isSurfDragging = widget.kind == .surfSpot && grabberDrag > 0
      let visualH = isSurfDragging ? baseH + grabberDrag : baseH
      let dragProgress = isSurfDragging ? min(grabberDrag / grabberFullDrag, 1.0) : 0
      let dragBlur = dragProgress * 14

      let isSurf = widget.kind == .surfSpot
      let rimWidth = 0.8 + (isSurf ? stackRimPulse : 0)
      let pushScale = isSurf ? stackPushScale * surfExpandScale : 1.0

      VStack(alignment: .leading, spacing: labelSpacing) {
        ZStack {
          ZStack {
            switch widget.kind {
            case .surfSpot:
              PhotoGridWidget(photos: GlassPhoto.curated)
                .blur(radius: photoExpandBlur)
                .opacity(widget.size == .large ? 1 : 0)
              SurfSpotWidget(size: widget.size == .large ? .medium : widget.size, entryIndex: sleepEntryIndex)
                .opacity(widget.size == .large || !stackSamples.isEmpty ? 0 : 1)
            case .retro: RetroWidget(size: widget.size, completionTrigger: retroCompleteTrigger, flipTrigger: retroFlipTrigger)
            }
          }
          .frame(width: visualW, height: visualH)
          .blur(radius: dragBlur)
          .clipShape(RoundedRectangle(cornerRadius: widgetCorner, style: .continuous))
          .background(UIKitGlassBackground(cornerRadius: widgetCorner))

          if widget.kind == .surfSpot {
            ForEach(Array(stackSamples.enumerated()), id: \.element.id) { index, sample in
              StackSampleWidget(sample: sample, habitTapTrigger: habitTapTrigger)
                  .frame(width: visualW, height: visualH)
                  .blur(radius: dragBlur + (widget.size == .large ? 18 : 0))
                  .opacity(widget.size == .large ? 0 : 1)
                  .clipShape(RoundedRectangle(cornerRadius: widgetCorner, style: .continuous))
                  .overlay {
                    let rimColor: Color = sampleRimColor(sample)
                    RoundedRectangle(cornerRadius: widgetCorner, style: .continuous)
                      .strokeBorder(
                        LinearGradient(
                          colors: [
                            rimColor.opacity(0.45),
                            rimColor.opacity(0.03),
                            rimColor.opacity(0.35)
                          ],
                          startPoint: .topLeading,
                          endPoint: .bottomTrailing
                        ),
                        lineWidth: rimWidth
                      )
                      .blendMode(.plusLighter)
                  }
                  .transition(
                    .asymmetric(
                      insertion: .scale(scale: stackAppearScale)
                        .combined(with: .opacity)
                        .combined(with: .modifier(
                          active: BlurTransitionModifier(radius: stackAppearBlur),
                          identity: BlurTransitionModifier(radius: 0)
                        )),
                      removal: .identity
                    )
                  )
            }
          }
        }
        .frame(width: visualW, height: visualH)
        .overlay {
          RoundedRectangle(cornerRadius: widgetCorner, style: .continuous)
            .strokeBorder(
              LinearGradient(
                colors: [
                  currentRimTint(for: widget).opacity(0.4),
                  currentRimTint(for: widget).opacity(0.03),
                  currentRimTint(for: widget).opacity(0.3)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
              ),
              lineWidth: rimWidth
            )
            .blendMode(.plusLighter)
        }
        .overlay {
          if isSurf && !stackSamples.isEmpty && widget.size != .large {
            RoundedRectangle(cornerRadius: widgetCorner + stackHaloInset, style: .continuous)
              .strokeBorder(
                LinearGradient(
                  colors: [
                    currentRimTint(for: widget).opacity(0.55),
                    currentRimTint(for: widget).opacity(0.08),
                    currentRimTint(for: widget).opacity(0.4)
                  ],
                  startPoint: .topLeading,
                  endPoint: .bottomTrailing
                ),
                lineWidth: stackHaloWidth + stackRimPulse * 0.6
              )
              .blendMode(.plusLighter)
              .padding(-stackHaloInset)
          }
        }
        .overlay(alignment: .trailing) {
          if widget.kind == .surfSpot && !stackSamples.isEmpty && widget.size != .large {
            StackPaginationDots(count: stackSamples.count + 1, activeIndex: stackSamples.count)
              .offset(x: stackDotsOffset)
              .opacity(stackDotsFaded ? 0 : 1)
          }
        }
        .scaleEffect(pushScale)
        .shadow(color: .black.opacity(iconShadow ? 0.18 : 0), radius: iconShadow ? 5 : 0, x: 0, y: iconShadow ? 2 : 0)
        .modifier(WiggleModifier(active: wiggleActive, amount: wiggleAmount, period: wigglePeriod, seed: seed(for: placed.id)))

        Text(currentWidgetLabel(for: widget))
          .font(.system(size: labelSize, weight: .medium))
          .foregroundStyle(.white)
          .shadow(color: .black.opacity(0.5), radius: 12.5, x: 0, y: 2)
          .lineLimit(1)
          .contentTransition(.opacity)
          .animation(.snappy, value: stackSamples.count)
          .frame(width: visualW, alignment: .center)
          .modifier(WiggleModifier(active: wiggleActive, amount: wiggleAmount, period: wigglePeriod, seed: seed(for: placed.id)))
      }
      .frame(width: w, alignment: .topLeading)
      .offset(x: xShift)
      .onLongPressGesture(minimumDuration: 0.5) { enterEditMode() }
    }
  }

  private func seed(for id: UUID) -> Double {
    Double(abs(id.hashValue) % 1000) / 1000.0
  }

  private func currentWidgetLabel(for widget: WidgetItem) -> String {
    if widget.kind == .surfSpot, let top = stackSamples.last {
      return top.kind.label
    }
    return widget.kind.label
  }

  private func currentRimTint(for widget: WidgetItem) -> Color {
    if widget.kind == .surfSpot, let topSample = stackSamples.last {
      return sampleRimColor(topSample)
    }
    return widget.kind.rimTint
  }

  private func sampleRimColor(_ sample: StackSample) -> Color {
    switch sample.kind {
    case .habit: return Color(red: 0.32, green: 0.78, blue: 0.40)
    case .photo(let photo): return photo.fallbackBottom
    }
  }

  private var grabberFullDrag: Double {
    2 * cellWidth + 2 * colSpacing
  }

  private func rippleDistance(for placed: PlacedItem) -> Double {
    let cx = Double(placed.col) + Double(placed.item.widthCells) / 2.0
    let cy = Double(placed.row) + Double(placed.item.heightCells) / 2.0
    let dx = cx - rippleOrigin.x
    let dy = cy - rippleOrigin.y
    return sqrt(dx * dx + dy * dy)
  }

  private func ripplePeak(for placed: PlacedItem) -> Double {
    let d = rippleDistance(for: placed)
    return 1.0 + rippleBoost * rippleAmplitude * exp(-d * rippleDecay)
  }

  private func rippleLiftAmount(for placed: PlacedItem) -> Double {
    let d = rippleDistance(for: placed)
    return rippleLift * rippleAmplitude * exp(-d * rippleDecay)
  }

  private var tunerHandle: some View {
    Button {
      showTuner.toggle()
    } label: {
      Image(systemName: showTuner ? "xmark" : "slider.horizontal.3")
        .font(.system(size: 14, weight: .bold))
        .foregroundStyle(.white)
        .frame(width: 36, height: 36)
        .background(Circle().fill(.black.opacity(0.55)))
    }
    .buttonStyle(.plain)
    .padding(.top, 60)
    .padding(.trailing, 12)
  }

  private var tunerPanel: some View {
    ScrollView {
      LazyVStack(alignment: .leading, spacing: 18) {
        HStack {
          Text("Tuner")
            .font(.system(size: 20, weight: .bold))
            .foregroundStyle(.white)
          Spacer()
          Button("Reset", systemImage: "arrow.counterclockwise") {
            resetCurrentTunerSection()
          }
          .font(.system(size: 13, weight: .semibold))
          .labelStyle(.iconOnly)
          .foregroundStyle(.white)
          .frame(width: 36, height: 36)
          .background(Circle().fill(.white.opacity(0.14)))
          .accessibilityLabel("Reset \(currentTunerTitle)")
        }
        .padding(.top, 4)

        if tunerWidget == "general" {
          generalTunerContent
        } else if tunerWidget == "sequence" {
          sequenceTunerContent
        } else if tunerWidget == "wiggle" {
          wigglePreviewContent
        } else {
          widgetTunerContent
        }

        Button {
          resetDefaults()
        } label: {
          Text("Reset to Defaults")
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(RoundedRectangle(cornerRadius: 14).fill(.white))
        }
        .buttonStyle(.plain)
        .padding(.top, 8)

        Button {
          copyCurrentValues()
        } label: {
          Text("Copy Current Values")
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(RoundedRectangle(cornerRadius: 14).fill(.white.opacity(0.18)))
        }
        .buttonStyle(.plain)
      }
      .padding(.horizontal, 22)
      .padding(.top, 18)
      .padding(.bottom, 112)
    }
    .scrollIndicators(.hidden)
    .safeAreaInset(edge: .bottom) {
      tunerTabBar
    }
  }

  private var tunerTabBar: some View {
    HStack {
      Picker("Section", selection: $tunerWidget) {
        Label("General", systemImage: "slider.horizontal.3").labelStyle(.iconOnly).tag("general")
        Label("Sequence", systemImage: "list.bullet.rectangle").labelStyle(.iconOnly).tag("sequence")
        Label("Wiggle", systemImage: "waveform.path.ecg").labelStyle(.iconOnly).tag("wiggle")
        Label("Tasks", systemImage: "checkmark.circle").labelStyle(.iconOnly).tag("tasks")
        Label("Surf", systemImage: "water.waves").labelStyle(.iconOnly).tag("surf")
        Label("Habits", systemImage: "flame.fill").labelStyle(.iconOnly).tag("habits")
        Label("Photos", systemImage: "photo.on.rectangle").labelStyle(.iconOnly).tag("photos")
      }
      .pickerStyle(.segmented)
    }
    .padding(10)
    .glassEffect(.regular.tint(.black.opacity(0.12)), in: .rect(cornerRadius: 22))
    .padding(.horizontal, 16)
    .padding(.bottom, 8)
  }

  private var currentTunerTitle: String {
    switch tunerWidget {
    case "sequence": return "Sequence"
    case "wiggle": return "Wiggle"
    case "tasks": return "Tasks"
    case "surf": return "Surf"
    case "habits": return "Habits"
    case "photos": return "Photos"
    default: return "General"
    }
  }

  private var generalTunerContent: some View {
    VStack(alignment: .leading, spacing: 14) {
      AnyView(iconSection)
      divider
      AnyView(gridSection)
      divider
      AnyView(searchDockSection)
      divider
      AnyView(dockSection)
      divider
      AnyView(tunerSlider("Wiggle", value: $wiggleAmount, range: 0...10, step: 0.1))
      divider
      AnyView(reflowSection)
      divider
      AnyView(rippleSection)
      divider
      AnyView(stackSection)
      divider
      AnyView(editBarSection)
      divider
      AnyView(wallpaperColorSection)
      divider
      AnyView(wallpaperShapeSection)
      divider
      AnyView(blobSection)
      divider
      AnyView(animSection)
    }
  }

  private var sequenceTunerContent: some View {
    VStack(alignment: .leading, spacing: 12) {
      sequenceStepCard("Long Press", detail: "Enter edit mode and start the choreography") {
        tunerSlider("Initial Wiggle", value: $sequenceInitialWiggle, range: 0...8, step: 0.1)
      }

      sequenceStepCard("Wiggle Builds", detail: "Wait, then ramp to a stronger shake") {
        tunerSlider("Wait Before", value: $sequenceRampDelay, range: 0...6, step: 0.1)
        tunerSlider("Duration", value: $sequenceRampDuration, range: 0.1...3, step: 0.05)
        tunerSlider("Peak Wiggle", value: $sequencePeakWiggle, range: 0...10, step: 0.1)
        curvePicker("Curve", selection: $sequenceRampCurve)
      }

      sequenceStepCard("Small Widget", detail: "Add Retro and settle the wiggle") {
        tunerSlider("Wait Before", value: $sequenceRetroDelay, range: 0...8, step: 0.1)
        tunerSlider("Spring Duration", value: $sequenceRetroDuration, range: 0.1...3, step: 0.05)
        tunerSlider("Spring Bounce", value: $sequenceRetroBounce, range: 0...0.9, step: 0.02)
        tunerSlider("Settle Duration", value: $sequenceSettleDuration, range: 0.1...3, step: 0.05)
        tunerSlider("Settled Wiggle", value: $sequenceSettledWiggle, range: 0...5, step: 0.1)
        curvePicker("Settle Curve", selection: $sequenceSettleCurve)
      }

      sequenceStepCard("Widget Details", detail: "Flip Retro, add Surf, then show sleep details") {
        tunerSlider("Flip Wait", value: $sequenceFlipDelay, range: 0...10, step: 0.1)
        tunerSlider("Surf Wait", value: $sequenceSurfDelay, range: 0...10, step: 0.1)
        tunerSlider("Detail Wait", value: $sequenceSleepDelay, range: 0...10, step: 0.1)
        curvePicker("Detail Curve", selection: $sequenceSleepCurve)
      }

      sequenceStepCard("Stack Samples", detail: "Push sample cards into the Surf widget") {
        tunerSlider("First Stack Wait", value: $sequenceStackOneDelay, range: 0...14, step: 0.1)
        tunerSlider("Habit Tap Wait", value: $sequenceHabitTapDelay, range: 0...14, step: 0.1)
        tunerSlider("Second Stack Wait", value: $sequenceStackTwoDelay, range: 0...14, step: 0.1)
        tunerSlider("Dots Fade Wait", value: $sequenceDotsDelay, range: 0...14, step: 0.1)
        tunerSlider("Dots Fade Duration", value: $sequenceDotsDuration, range: 0.1...2, step: 0.025)
      }

      sequenceStepCard("Expand and Finish", detail: "Open the large widget, stop the wiggle, then exit") {
        tunerSlider("Expand Wait", value: $sequenceExpandDelay, range: 0...16, step: 0.1)
        tunerSlider("Wiggle Stop Duration", value: $sequenceExpandSettleDuration, range: 0.1...3, step: 0.05)
        tunerSlider("Exit Wait", value: $sequenceEndDelay, range: 0...20, step: 0.1)
      }
    }
  }

  private var wigglePreviewContent: some View {
    VStack(alignment: .leading, spacing: 14) {
      Toggle(isOn: $previewWiggle) {
        Text("Preview Wiggle").foregroundStyle(.white).font(.system(size: 13))
      }
      .tint(.white)

      tunerSlider("Wiggle Amount", value: $wiggleAmount, range: 0...10, step: 0.1)
      tunerSlider("Wiggle Speed", value: $wigglePeriod, range: 0.06...0.4, step: 0.01)

      Text("Lower speed values move faster. This preview does not start the long-press sequence.")
        .font(.system(size: 12, weight: .medium))
        .foregroundStyle(.white.opacity(0.62))
        .fixedSize(horizontal: false, vertical: true)
    }
  }

  private func sequenceStepCard<Content: View>(
    _ title: String,
    detail: String,
    @ViewBuilder content: () -> Content
  ) -> some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack(alignment: .top, spacing: 10) {
        Image(systemName: "circle.fill")
          .font(.system(size: 7, weight: .bold))
          .foregroundStyle(.white.opacity(0.8))
          .frame(width: 16, height: 22)
        VStack(alignment: .leading, spacing: 3) {
          Text(title)
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.white)
          Text(detail)
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(.white.opacity(0.62))
            .fixedSize(horizontal: false, vertical: true)
        }
      }
      content()
        .padding(.leading, 26)
    }
    .padding(14)
    .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.white.opacity(0.08)))
    .overlay {
      RoundedRectangle(cornerRadius: 16, style: .continuous)
        .strokeBorder(.white.opacity(0.12), lineWidth: 1)
    }
  }

  private func curvePicker(_ title: String, selection: Binding<String>) -> some View {
    Picker(title, selection: selection) {
      Text("Spring").tag("spring")
      Text("Smooth").tag("smooth")
      Text("Snappy").tag("snappy")
      Text("Ease In").tag("easeIn")
      Text("Ease Out").tag("easeOut")
      Text("Ease In Out").tag("easeInOut")
      Text("Linear").tag("linear")
    }
    .pickerStyle(.menu)
    .tint(.white)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  @ViewBuilder
  private var iconSection: some View {
    Toggle(isOn: $iconShadow) {
      Text("Icon Shadow").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    tunerSlider("Icon Size", value: $iconSize, range: 40...90, step: 1)
    tunerSlider("Icon Corner", value: $iconCorner, range: 6...30, step: 0.5)
    tunerSlider("Label Size", value: $labelSize, range: 8...16, step: 0.5)
    tunerSlider("Label Gap", value: $labelGap, range: 0...12, step: 0.5)
  }

  @ViewBuilder
  private var gridSection: some View {
    tunerSlider("Cell Width", value: $cellWidth, range: 50...100, step: 0.5)
    tunerSlider("Cell Height", value: $cellHeight, range: 60...110, step: 0.5)
    tunerSlider("Col Spacing", value: $colSpacing, range: 0...40, step: 0.33)
    tunerSlider("Row Spacing", value: $rowSpacing, range: 0...40, step: 0.33)
    tunerSlider("Grid Top Pad", value: $gridTopPadding, range: 0...140, step: 0.5)
    tunerSlider("Grid H Pad", value: $gridHPadding, range: 0...40, step: 0.5)
  }

  @ViewBuilder
  private var searchDockSection: some View {
    tunerSlider("Search W", value: $searchWidth, range: 50...250, step: 1)
    tunerSlider("Search H", value: $searchHeight, range: 20...50, step: 0.5)
    tunerSlider("Search→Dock", value: $searchBottomGap, range: 0...40, step: 0.5)
    Toggle(isOn: $searchGlassClear) {
      Text("Search Clear Glass").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    Toggle(isOn: $searchDark) {
      Text("Search Dark").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    Toggle(isOn: $dockGlassClear) {
      Text("Dock Clear Glass").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    Toggle(isOn: $dockDark) {
      Text("Dock Dark").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
  }

  @ViewBuilder
  private var dockSection: some View {
    tunerSlider("Dock Corner", value: $dockCorner, range: 0...50, step: 0.5)
    tunerSlider("Dock Icon Spacing", value: $dockIconSpacing, range: 0...60, step: 0.5)
    tunerSlider("Dock Y Offset", value: $dockYOffset, range: -100...100, step: 0.5)
    tunerSlider("Dock Outer H Pad", value: $dockOuterHPadding, range: 0...40, step: 0.5)
    tunerSlider("Dock Outer Top", value: $dockOuterTopPadding, range: 0...40, step: 0.5)
    tunerSlider("Dock Outer Bot", value: $dockOuterBottomPadding, range: 0...40, step: 0.5)
    tunerSlider("Dock Inner H Pad", value: $dockInnerHPadding, range: 0...40, step: 0.5)
    tunerSlider("Dock Inner Top", value: $dockInnerTopPadding, range: 0...40, step: 0.5)
    tunerSlider("Dock Inner Bot", value: $dockInnerBottomPadding, range: 0...40, step: 0.5)
  }

  @ViewBuilder
  private var reflowSection: some View {
    tunerSlider("Reflow Duration", value: $reflowDuration, range: 0.1...1.5, step: 0.05)
    tunerSlider("Reflow Bounce", value: $reflowBounce, range: 0...0.7, step: 0.02)
    tunerSlider("Morph Scale", value: $morphScale, range: 0.1...1, step: 0.02)
    tunerSlider("Morph Blur", value: $morphBlur, range: 0...40, step: 1)
  }

  @ViewBuilder
  private var rippleSection: some View {
    tunerSlider("Ripple Boost", value: $rippleBoost, range: 0...0.8, step: 0.01)
    tunerSlider("Ripple Lift", value: $rippleLift, range: 0...60, step: 1)
    tunerSlider("Ripple Stagger", value: $rippleStagger, range: 0...0.3, step: 0.01)
    tunerSlider("Ripple Decay", value: $rippleDecay, range: 0...1.5, step: 0.02)
    tunerSlider("Ripple Settle", value: $rippleSettle, range: 0.1...1.8, step: 0.05)
    tunerSlider("Ripple Bounce", value: $rippleBounce, range: 0...0.85, step: 0.02)
    tunerSlider("Ripple Rise", value: $rippleRise, range: 0.05...0.6, step: 0.01)
  }

  @ViewBuilder
  private var stackSection: some View {
    tunerSlider("Stack Duration", value: $stackAppearDuration, range: 0.1...1.5, step: 0.05)
    tunerSlider("Stack Bounce", value: $stackAppearBounce, range: 0...0.7, step: 0.02)
    tunerSlider("Stack Start Scale", value: $stackAppearScale, range: 1.0...3.0, step: 0.05)
    tunerSlider("Stack Delay", value: $stackAppearDelay, range: 0...1, step: 0.02)
    tunerSlider("Stack Blur", value: $stackAppearBlur, range: 0...40, step: 1)
    tunerSlider("Stack Push Depth", value: $stackPushDepth, range: 0...0.2, step: 0.005)
    tunerSlider("Stack Dots Offset", value: $stackDotsOffset, range: 0...30, step: 0.5)
    tunerSlider("Stack Halo Inset", value: $stackHaloInset, range: 0...12, step: 0.5)
    tunerSlider("Stack Halo Width", value: $stackHaloWidth, range: 0...3, step: 0.1)
    tunerSlider("Widget Corner", value: $widgetCorner, range: 0...50, step: 0.5)
  }

  @ViewBuilder
  private var editBarSection: some View {
    Text("Edit Bar").font(.system(size: 12, weight: .bold)).foregroundStyle(.white.opacity(0.7))
    tunerSlider("Offset Y", value: $editBarOffsetY, range: -40...80, step: 0.5)
    tunerSlider("Center Inset", value: $editButtonInset, range: 40...100, step: 0.5)
  }

  @ViewBuilder
  private var wallpaperColorSection: some View {
    Text("Wallpaper").font(.system(size: 12, weight: .bold)).foregroundStyle(.white.opacity(0.7))
    tunerSlider("Sky R", value: $wpSkyR, range: 0...1, step: 0.01)
    tunerSlider("Sky G", value: $wpSkyG, range: 0...1, step: 0.01)
    tunerSlider("Sky B", value: $wpSkyB, range: 0...1, step: 0.01)
    tunerSlider("Peach R", value: $wpPeachR, range: 0...1, step: 0.01)
    tunerSlider("Peach G", value: $wpPeachG, range: 0...1, step: 0.01)
    tunerSlider("Peach B", value: $wpPeachB, range: 0...1, step: 0.01)
    tunerSlider("Dune R", value: $wpDuneR, range: 0...1, step: 0.01)
    tunerSlider("Dune G", value: $wpDuneG, range: 0...1, step: 0.01)
    tunerSlider("Dune B", value: $wpDuneB, range: 0...1, step: 0.01)
    tunerSlider("Shadow R", value: $wpShadowR, range: 0...1, step: 0.01)
    tunerSlider("Shadow G", value: $wpShadowG, range: 0...1, step: 0.01)
    tunerSlider("Shadow B", value: $wpShadowB, range: 0...1, step: 0.01)
  }

  @ViewBuilder
  private var wallpaperShapeSection: some View {
    tunerSlider("Horizon Y", value: $wpHorizonY, range: 0.05...0.6, step: 0.01)
    tunerSlider("Dune Top Y", value: $wpDuneTopY, range: 0.2...0.7, step: 0.01)
    tunerSlider("Crease X", value: $wpCreaseX, range: 0...1, step: 0.01)
    tunerSlider("Crease Y", value: $wpCreaseY, range: 0.2...0.9, step: 0.01)
    tunerSlider("Ridge X", value: $wpRidgeX, range: 0...1, step: 0.01)
    tunerSlider("Ridge Y", value: $wpRidgeY, range: 0.2...0.9, step: 0.01)
    tunerSlider("Hue Rotate", value: $wpHueRotate, range: -180...180, step: 1)
    tunerSlider("Brightness", value: $wpBrightness, range: -0.3...0.3, step: 0.01)
    tunerSlider("Saturation", value: $wpSaturation, range: 0...2, step: 0.01)
    tunerSlider("Blur", value: $wpBlur, range: 0...80, step: 0.5)
    tunerSlider("Dune Blur", value: $wpDuneBlur, range: 0...120, step: 1)
    tunerSlider("Dune Blur Start", value: $wpDuneBlurStart, range: 0...1, step: 0.01)
    tunerSlider("Dune Blur End", value: $wpDuneBlurEnd, range: 0...1, step: 0.01)
  }

  @ViewBuilder
  private var blobSection: some View {
    Toggle(isOn: $wpBlobEnabled) {
      Text("Refraction Blob").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    tunerSlider("Blob X", value: $wpBlobX, range: 0...1, step: 0.01)
    tunerSlider("Blob Y", value: $wpBlobY, range: 0.5...1, step: 0.01)
    tunerSlider("Blob Size", value: $wpBlobSize, range: 60...600, step: 2)
    tunerSlider("Blob Blur", value: $wpBlobBlur, range: 0...80, step: 0.5)
    tunerSlider("Blob Opacity", value: $wpBlobOpacity, range: 0...1, step: 0.01)
    tunerSlider("Blob R", value: $wpBlobR, range: 0...1, step: 0.01)
    tunerSlider("Blob G", value: $wpBlobG, range: 0...1, step: 0.01)
    tunerSlider("Blob B", value: $wpBlobB, range: 0...1, step: 0.01)
    tunerSlider("Blob Drift X", value: $wpBlobDriftX, range: 0...0.3, step: 0.005)
    tunerSlider("Blob Drift Y", value: $wpBlobDriftY, range: 0...0.2, step: 0.005)
  }

  @ViewBuilder
  private var animSection: some View {
    Toggle(isOn: $wpAnimEnabled) {
      Text("Animate Wallpaper").foregroundStyle(.white).font(.system(size: 13))
    }
    .tint(.white)
    tunerSlider("Anim Speed", value: $wpAnimSpeed, range: 0...2, step: 0.01)
    tunerSlider("Anim Amp X", value: $wpAnimAmpX, range: 0...0.25, step: 0.005)
    tunerSlider("Anim Amp Y", value: $wpAnimAmpY, range: 0...0.25, step: 0.005)
    tunerSlider("Anim Hue", value: $wpAnimHue, range: 0...60, step: 0.5)
    tunerSlider("Anim Color Mix", value: $wpAnimColorMix, range: 0...0.5, step: 0.01)
    Button {
      resetWallpaper()
    } label: {
      Text("Reset Wallpaper")
        .font(.system(size: 13, weight: .semibold))
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .background(RoundedRectangle(cornerRadius: 10).fill(.white.opacity(0.18)))
    }
    .buttonStyle(.plain)
  }

  private var divider: some View {
    Rectangle().fill(.white.opacity(0.18)).frame(height: 1).padding(.vertical, 6)
  }

  @ViewBuilder
  private var widgetTunerContent: some View {
    VStack(alignment: .leading, spacing: 14) {
      switch tunerWidget {
      case "surf":
        tunerSlider("H Padding", value: $surfHPad, range: 0...40, step: 0.5)
        tunerSlider("V Padding", value: $surfVPad, range: 0...40, step: 0.5)
        colorTuner("Top", r: $surfC1R, g: $surfC1G, b: $surfC1B)
        colorTuner("Mid", r: $surfC2R, g: $surfC2G, b: $surfC2B)
        colorTuner("Bottom", r: $surfC3R, g: $surfC3G, b: $surfC3B)
      case "habits":
        tunerSlider("H Padding", value: $habitsHPad, range: 0...40, step: 0.5)
        tunerSlider("V Padding", value: $habitsVPad, range: 0...40, step: 0.5)
        colorTuner("Top", r: $habitsC1R, g: $habitsC1G, b: $habitsC1B)
        colorTuner("Bottom", r: $habitsC2R, g: $habitsC2G, b: $habitsC2B)
      case "photos":
        tunerSlider("H Padding", value: $photosHPad, range: 0...40, step: 0.5)
        tunerSlider("V Padding", value: $photosVPad, range: 0...40, step: 0.5)
        tunerSlider("Overlay", value: $photosOverlay, range: 0...1, step: 0.02)
      default:
        tunerSlider("H Padding", value: $tasksHPad, range: 0...40, step: 0.5)
        tunerSlider("V Padding", value: $tasksVPad, range: 0...40, step: 0.5)
      }
    }
  }

  private func colorTuner(_ label: String, r: Binding<Double>, g: Binding<Double>, b: Binding<Double>) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(spacing: 8) {
        RoundedRectangle(cornerRadius: 4, style: .continuous)
          .fill(Color(red: r.wrappedValue, green: g.wrappedValue, blue: b.wrappedValue))
          .frame(width: 18, height: 18)
          .overlay(RoundedRectangle(cornerRadius: 4).strokeBorder(.white.opacity(0.3), lineWidth: 0.5))
        Text(label).font(.system(size: 11, weight: .semibold)).foregroundStyle(.white.opacity(0.85))
        Spacer()
      }
      tunerSlider("R", value: r, range: 0...1, step: 0.01)
      tunerSlider("G", value: g, range: 0...1, step: 0.01)
      tunerSlider("B", value: b, range: 0...1, step: 0.01)
    }
  }

  private func tunerSlider(_ title: String, value: Binding<Double>, range: ClosedRange<Double>, step: Double) -> some View {
    VStack(alignment: .leading, spacing: 6) {
      HStack {
        Text(title).font(.system(size: 11, weight: .medium)).foregroundStyle(.white.opacity(0.85))
        Spacer()
        Text(String(format: "%.1f", value.wrappedValue))
          .font(.system(size: 11, weight: .medium).monospacedDigit())
          .foregroundStyle(.white.opacity(0.7))
      }
      Slider(value: value, in: range, step: step).tint(.white)
    }
    .padding(.vertical, 3)
  }

  private func copyCurrentValues() {
    let text = """
    iconSize = \(iconSize)
    iconCorner = \(iconCorner)
    cellWidth = \(cellWidth)
    cellHeight = \(cellHeight)
    colSpacing = \(colSpacing)
    rowSpacing = \(rowSpacing)
    gridTopPadding = \(gridTopPadding)
    gridHPadding = \(gridHPadding)
    labelSize = \(labelSize)
    labelGap = \(labelGap)
    dockCorner = \(dockCorner)
    dockOuterHPadding = \(dockOuterHPadding)
    dockOuterTopPadding = \(dockOuterTopPadding)
    dockOuterBottomPadding = \(dockOuterBottomPadding)
    dockInnerHPadding = \(dockInnerHPadding)
    dockInnerTopPadding = \(dockInnerTopPadding)
    dockInnerBottomPadding = \(dockInnerBottomPadding)
    dockIconSpacing = \(dockIconSpacing)
    dockYOffset = \(dockYOffset)
    searchWidth = \(searchWidth)
    searchHeight = \(searchHeight)
    searchBottomGap = \(searchBottomGap)
    wiggleAmount = \(wiggleAmount)
    """
    print("=== Tuner Values ===\n\(text)\n====================")

    DispatchQueue.global(qos: .userInitiated).async {
      let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
      let url = docs.appendingPathComponent("tuner_values.txt")
      try? text.write(to: url, atomically: true, encoding: .utf8)

      DispatchQueue.main.async {
        UIPasteboard.general.string = text
      }
    }
  }

  private func resetDefaults() {
    resetGeneralDefaults()
    resetSequenceDefaults()
    resetWiggleDefaults()
    resetWidgetDefaults("tasks")
    resetWidgetDefaults("surf")
    resetWidgetDefaults("habits")
    resetWidgetDefaults("photos")
  }

  private func resetCurrentTunerSection() {
    switch tunerWidget {
    case "sequence": resetSequenceDefaults()
    case "wiggle": resetWiggleDefaults()
    case "tasks", "surf", "habits", "photos": resetWidgetDefaults(tunerWidget)
    default: resetGeneralDefaults()
    }
  }

  private func resetGeneralDefaults() {
    wiggleAmount = 2.5
    iconSize = 69
    iconCorner = 13.4
    cellWidth = 60.5
    cellHeight = 78.5
    colSpacing = 36.63
    rowSpacing = 26.07
    gridTopPadding = 27
    gridHPadding = 22.5
    labelSize = 12
    labelGap = 5
    iconShadow = false
    dockCorner = 38
    dockOuterHPadding = 17
    dockOuterTopPadding = 20
    dockOuterBottomPadding = 16
    dockInnerHPadding = 19
    dockInnerTopPadding = 20
    dockInnerBottomPadding = 19
    dockIconSpacing = 24
    dockYOffset = 32
    searchWidth = 77
    searchHeight = 30
    searchBottomGap = 0
    reflowDuration = 0.5
    reflowBounce = 0.25
    morphScale = 0.55
    morphBlur = 18
    rippleBoost = 0.45
    rippleStagger = 0.11
    rippleDecay = 0.06
    rippleSettle = 0.85
    rippleBounce = 0.75
    rippleLift = 22
    rippleRise = 0.22
    resetWallpaper()
  }

  private func resetWiggleDefaults() {
    wiggleAmount = 2.5
    wigglePeriod = 0.18
    previewWiggle = false
  }

  private func resetSequenceDefaults() {
    sequenceInitialWiggle = 1.4
    sequenceRampDelay = 2.0
    sequenceRampDuration = 1.1
    sequenceRampCurve = "easeIn"
    sequencePeakWiggle = 4.5
    sequenceRetroDelay = 2.0
    sequenceRetroDuration = 1.0
    sequenceRetroBounce = 0.42
    sequenceSettleDuration = 1.4
    sequenceSettleCurve = "easeInOut"
    sequenceSettledWiggle = 0.3
    sequenceFlipDelay = 1.5
    sequenceSurfDelay = 0.8
    sequenceSleepDelay = 1.0
    sequenceSleepCurve = "snappy"
    sequenceStackOneDelay = 1.0
    sequenceHabitTapDelay = 0.9
    sequenceStackTwoDelay = 0.9
    sequenceDotsDelay = 0.95
    sequenceDotsDuration = 0.575
    sequenceExpandDelay = 0.95
    sequenceExpandSettleDuration = 1.04
    sequenceEndDelay = 1.7
  }

  private func resetWidgetDefaults(_ section: String) {
    switch section {
    case "surf":
      surfC1R = 0.36; surfC1G = 0.74; surfC1B = 1.00
      surfC2R = 0.18; surfC2G = 0.50; surfC2B = 0.94
      surfC3R = 0.05; surfC3G = 0.24; surfC3B = 0.62
      surfHPad = 14
      surfVPad = 14
    case "habits":
      habitsC1R = 0.32; habitsC1G = 0.78; habitsC1B = 0.40
      habitsC2R = 0.05; habitsC2G = 0.40; habitsC2B = 0.20
      habitsHPad = 14
      habitsVPad = 14
    case "photos":
      photosHPad = 20
      photosVPad = 20
      photosOverlay = 0.55
    default:
      tasksHPad = 14
      tasksVPad = 13
    }
  }

  private func resetWallpaper() {
    wpSkyR = 0.439; wpSkyG = 0.286; wpSkyB = 0.733
    wpPeachR = 1.000; wpPeachG = 0.408; wpPeachB = 0.420
    wpDuneR = 1.000; wpDuneG = 0.431; wpDuneB = 0.243
    wpShadowR = 0.65; wpShadowG = 0.20; wpShadowB = 0.50
    wpBlur = 0
    wpDuneBlur = 60
    wpDuneBlurStart = 0.30
    wpDuneBlurEnd = 0.55
    wpBlobEnabled = true
    wpBlobX = 0.5; wpBlobY = 0.88
    wpBlobSize = 220; wpBlobBlur = 8; wpBlobOpacity = 1.0
    wpBlobR = 1.0; wpBlobG = 0.78; wpBlobB = 0.55
    wpBlobDriftX = 0.08; wpBlobDriftY = 0.03
    wpHorizonY = 0.30
    wpDuneTopY = 0.42
    wpCreaseX = 0.42
    wpCreaseY = 0.52
    wpRidgeX = 0.66
    wpRidgeY = 0.40
    wpHueRotate = 0
    wpBrightness = 0
    wpSaturation = 1.05
    wpAnimSpeed = 0.45
    wpAnimAmpX = 0.07
    wpAnimAmpY = 0.05
    wpAnimHue = 0
    wpAnimColorMix = 0.22
    wpAnimEnabled = true
  }

  private var holdHintCenterY: Double {
    let rows = Double(min(max(gridRowCount, 1), Self.maxRowsPerPage))
    let iconsBottom = safeAreaTop + gridTopPadding + (rows - 1) * (cellHeight + rowSpacing)
      + iconSize + labelGap + labelSize * 1.4
    return (iconsBottom + searchPillFrame.minY) / 2
  }

  private var holdHint: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(spacing: 10) {
        Image(systemName: "hand.tap.fill")
          .symbolEffect(.bounce.down, options: .repeat(.periodic(delay: 1.6)), isActive: !reduceMotion)
          .frame(width: 22)
        Text("Touch and hold to start")
      }
      HStack(spacing: 10) {
        Image(systemName: "slider.horizontal.3")
          .frame(width: 22)
        Text("Two-finger tap to tune everything")
      }
    }
    .font(.system(size: 14, weight: .semibold))
    .foregroundStyle(.white)
    .padding(.horizontal, 18)
    .padding(.vertical, 12)
    .glassEffect(.clear, in: .rect(cornerRadius: 22))
    .environment(\.colorScheme, .light)
    .accessibilityElement(children: .combine)
    .allowsHitTesting(false)
  }

  private var searchPill: some View {
    HStack(spacing: 4) {
      Image(systemName: "magnifyingglass")
        .font(.system(size: 10, weight: .semibold))
      Text("Search")
        .font(.system(size: 11, weight: .regular))
    }
    .foregroundStyle(.white.opacity(0.95))
    .frame(width: searchWidth, height: searchHeight)
    .glassEffect(searchGlassClear ? .clear : .regular, in: Capsule())
    .environment(\.colorScheme, searchDark ? .dark : .light)
  }

  private var dockOuter: some View {
    dockInner
      .padding(.horizontal, dockOuterHPadding)
      .padding(.top, dockOuterTopPadding)
      .padding(.bottom, dockOuterBottomPadding)
  }

  private var dockInner: some View {
    HStack(spacing: dockIconSpacing) {
      ForEach(dockApps) { app in
        AppIconView(
          item: app,
          isEditing: isEditing,
          wiggleAmount: wiggleAmount,
              showLabel: false,
          size: iconSize,
          cornerRadius: iconCorner,
          labelSize: labelSize,
          labelGap: labelGap,
          iconShadow: iconShadow,
          isWiggleActive: wiggleActive,
          wigglePeriod: wigglePeriod
        )
        .onLongPressGesture(minimumDuration: 0.5) { enterEditMode() }
      }
    }
    .padding(.horizontal, dockInnerHPadding)
    .padding(.top, dockInnerTopPadding)
    .padding(.bottom, dockInnerBottomPadding)
    .glassEffect(dockGlassClear ? .clear : .regular, in: RoundedRectangle(cornerRadius: dockCorner, style: .continuous))
    .environment(\.colorScheme, dockDark ? .dark : .light)
  }

  private var replayButton: some View {
    Button {
      enterEditMode()
    } label: {
      Image(systemName: "arrow.clockwise")
        .font(.system(size: 14, weight: .bold))
        .foregroundStyle(.white)
        .frame(width: 36, height: 36)
        .background(Circle().fill(.black.opacity(0.55)))
    }
    .buttonStyle(.plain)
    .padding(.top, 60)
    .padding(.leading, 12)
  }

  private func editTopBar(width: Double) -> some View {
    HStack(spacing: 0) {
      editPillSlot { editPill(title: "Edit") {} }
      Spacer(minLength: 0)
      editPillSlot { editPill(title: "Done") { exitEditMode() } }
    }
    .frame(width: width)
  }

  private func editPillSlot<Pill: View>(@ViewBuilder _ pill: () -> Pill) -> some View {
    ZStack {
      if isEditing {
        pill()
          .transition(
            .modifier(
              active: EditPillScaleModifier(scale: 0.90),
              identity: EditPillScaleModifier(scale: 0.95)
            )
            .combined(with: .opacity)
          )
      }
    }
    .frame(width: editButtonInset * 2)
  }

  // iOS centers its jiggle-mode buttons on the Dynamic Island, whose center line
  // sits about 29.5 points above the bottom of the top safe area.
  private static func editBarCenterY(safeTop: Double) -> Double {
    safeTop >= 55 ? safeTop - 29.5 : max(safeTop / 2, 18)
  }

  private func editPill(title: String, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      Text(title)
        .font(.system(size: 16, weight: .bold))
        .foregroundStyle(.white)
        .padding(.horizontal, 19)
        .padding(.vertical, 8)
        .glassEffect(.clear, in: Capsule())
        .environment(\.colorScheme, .light)
    }
    .buttonStyle(.plain)
  }

  private func enterEditMode() {
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.impactOccurred()
    sleepEntryIndex = 0
    habitTapTrigger = 0
    withAnimation(.spring(duration: 0.42, bounce: 0.3)) {
      isEditing = true
      showsHoldHint = false
    }
    runEditSequence()
  }

  private func exitEditMode() {
    withAnimation(.spring(duration: 0.42, bounce: 0.2)) {
      isEditing = false
    }
    cancelSequence()
  }

  private func cancelSequence() {
    sequenceTasks.forEach { $0.cancel() }
    sequenceTasks.removeAll()
  }

  private func scheduleSequence(after delay: TimeInterval, action: @escaping () -> Void) {
    let task = DispatchWorkItem(block: action)
    sequenceTasks.append(task)
    DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: task)
  }

  private func tunedAnimation(_ kind: String, duration: Double, bounce: Double = 0.3) -> Animation {
    switch kind {
    case "spring": return .spring(duration: duration, bounce: bounce)
    case "smooth": return .smooth(duration: duration)
    case "snappy": return .snappy(duration: duration)
    case "easeIn": return .easeIn(duration: duration)
    case "easeOut": return .easeOut(duration: duration)
    case "linear": return .linear(duration: duration)
    default: return .easeInOut(duration: duration)
    }
  }

  private func runEditSequence() {
    cancelSequence()
    previewWiggle = false

    var clear = Transaction()
    clear.disablesAnimations = true
    withTransaction(clear) {
      widgetSlots.removeAll()
      stackSamples.removeAll()
      wiggleAmount = sequenceInitialWiggle
      stackDotsFaded = false
      retroCompleteTrigger = 0
      retroFlipTrigger = 0
    }

    let widgetAddAnimation = tunedAnimation("spring", duration: sequenceRetroDuration, bounce: sequenceRetroBounce)
    var elapsed: Double = 0

    elapsed += sequenceRampDelay
    scheduleSequence(after: elapsed) {
      withAnimation(tunedAnimation(sequenceRampCurve, duration: sequenceRampDuration)) {
        wiggleAmount = sequencePeakWiggle
      }
    }

    elapsed += sequenceRetroDelay
    scheduleSequence(after: elapsed) {
      toggleRetroWidget(animation: widgetAddAnimation)
      withAnimation(tunedAnimation(sequenceSettleCurve, duration: sequenceSettleDuration)) {
        wiggleAmount = sequenceSettledWiggle
      }
    }
    elapsed += sequenceFlipDelay
    scheduleSequence(after: elapsed) {
      retroFlipTrigger += 1
    }
    elapsed += sequenceSurfDelay
    scheduleSequence(after: elapsed) {
      toggleSurfWidget(animation: widgetAddAnimation)
    }
    elapsed += sequenceSleepDelay
    scheduleSequence(after: elapsed) {
      withAnimation(tunedAnimation(sequenceSleepCurve, duration: 0.35)) { sleepEntryIndex += 1 }
    }
    elapsed += sequenceStackOneDelay
    scheduleSequence(after: elapsed) { addToStack() }
    elapsed += sequenceHabitTapDelay
    scheduleSequence(after: elapsed) { habitTapTrigger += 1 }
    elapsed += sequenceStackTwoDelay
    scheduleSequence(after: elapsed) { addToStack() }
    elapsed += sequenceDotsDelay
    scheduleSequence(after: elapsed) {
      withAnimation(.easeInOut(duration: sequenceDotsDuration)) { stackDotsFaded = true }
    }
    elapsed += sequenceExpandDelay
    scheduleSequence(after: elapsed) {
      expandSurfWidget(expandDuration: sequenceExpandSettleDuration)
      withAnimation(.easeInOut(duration: sequenceExpandSettleDuration)) {
        wiggleAmount = 0
      }
    }
    elapsed += sequenceEndDelay
    scheduleSequence(after: elapsed) { exitEditMode() }
  }

  private func toggleWidget(kind: WidgetKind, size: WidgetSize, at position: (col: Int, row: Int), animation: Animation? = nil) {
    let generator = UIImpactFeedbackGenerator(style: .light)
    generator.impactOccurred()

    rippleOrigin = CGPoint(
      x: Double(position.col) + Double(size.cols) / 2.0,
      y: Double(position.row) + Double(size.rows) / 2.0
    )
    rippleTrigger = UUID()

    withAnimation(animation ?? reflowAnimation) {
      if let idx = widgetSlots.firstIndex(where: { $0.widget.kind == kind }) {
        widgetSlots.remove(at: idx)
      } else {
        widgetSlots.append(WidgetSlot(
          widget: WidgetItem(size: size, kind: kind),
          col: position.col,
          row: position.row
        ))
      }
    }
  }

  private func toggleSurfWidget(animation: Animation? = nil) {
    toggleWidget(kind: .surfSpot, size: .medium, at: (0, 2), animation: animation)
  }

  private func toggleRetroWidget(animation: Animation? = nil) {
    toggleWidget(kind: .retro, size: .small, at: (0, 0), animation: animation)
  }

  private func addToStack() {
    guard stackSamples.count < 2 else { return }

    let generator = UIImpactFeedbackGenerator(style: .soft)
    generator.impactOccurred()

    if let surf = widgetSlots.first(where: { $0.widget.kind == .surfSpot }) {
      rippleOrigin = CGPoint(
        x: Double(surf.col) + Double(surf.widget.size.cols) / 2.0,
        y: Double(surf.row) + Double(surf.widget.size.rows) / 2.0
      )
      rippleTrigger = UUID()
    }

    let nextIndex = stackSamples.count
    let nextHue = Double((stackSamples.count + 1) % 8) / 8.0
    let kind: StackSampleKind = nextIndex == 0 ? .habit : .photo(GlassPhoto.sample(at: 0))
    let sample = StackSample(hue: nextHue, kind: kind)

    DispatchQueue.main.asyncAfter(deadline: .now() + stackAppearDelay) {
      withAnimation(.spring(duration: 0.21, bounce: 0.2)) {
        stackPushScale = 1.0 - stackPushDepth
        stackRimPulse = 1.6
      }
      withAnimation(.spring(duration: stackAppearDuration, bounce: stackAppearBounce)) {
        stackSamples.append(sample)
      }
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
        withAnimation(.spring(duration: 0.52, bounce: 0.55)) {
          stackPushScale = 1.0
        }
        withAnimation(.easeOut(duration: 0.575)) {
          stackRimPulse = 0
        }
      }
    }
  }

  private func expandSurfWidget(expandDuration: Double = 1.04) {
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.impactOccurred()
    guard let idx = widgetSlots.firstIndex(where: { $0.widget.kind == .surfSpot }) else { return }
    let goingLarge = widgetSlots[idx].widget.size != .large

    if goingLarge {
      var tx = Transaction()
      tx.disablesAnimations = true
      withTransaction(tx) {
        photoExpandBlur = 24
      }
    }

    withAnimation(.spring(duration: expandDuration, bounce: 0.28)) {
      widgetSlots[idx].widget.size = goingLarge ? .large : .medium
      photoExpandBlur = 0
    }
    withAnimation(.easeInOut(duration: expandDuration)) {
      surfExpandScale = 1.06
    }

    let bounceFeedback = UIImpactFeedbackGenerator(style: .rigid)
    bounceFeedback.impactOccurred()

    let surf = widgetSlots[idx]
    let projectedSize: WidgetSize = goingLarge ? .large : .medium
    let originX = Double(surf.col) + Double(projectedSize.cols) / 2.0
    let originY = Double(surf.row) + Double(projectedSize.rows) / 2.0
    DispatchQueue.main.async {
      rippleAmplitude = 2.4
      rippleOrigin = CGPoint(x: originX, y: originY)
      rippleTrigger = UUID()
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
      rippleAmplitude = 1.0
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
      withAnimation(.spring(duration: 0.55, bounce: 0.55)) {
        surfExpandScale = 1.0
      }
    }
  }

  private func clearStack() {
    withAnimation(.spring(duration: 0.46, bounce: 0.2)) {
      stackSamples.removeAll()
    }
  }

}

struct BlurTransitionModifier: ViewModifier {
  var radius: Double
  func body(content: Content) -> some View {
    content.blur(radius: radius)
  }
}

struct EditPillScaleModifier: ViewModifier {
  var scale: Double
  func body(content: Content) -> some View {
    content.scaleEffect(scale)
  }
}

struct WiggleValueLabel: AnimatableModifier {
  var value: Double
  var animatableData: Double {
    get { value }
    set { value = newValue }
  }

  func body(content: Content) -> some View {
    content.overlay {
      Text(String(format: "wiggle: %.2f", value))
        .font(.system(size: 12, weight: .semibold, design: .monospaced))
        .foregroundStyle(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(Capsule().fill(.black.opacity(0.55)))
        .fixedSize()
    }
  }
}

struct AppSlideOutModifier: ViewModifier {
  var progress: Double
  func body(content: Content) -> some View {
    content
      .offset(x: progress * 600)
      .blur(radius: progress * 22)
      .opacity(1 - progress)
  }
}

struct RippleModifier: ViewModifier {
  var trigger: UUID?
  var distance: Double
  var stagger: Double
  var peak: Double
  var lift: Double
  var rise: Double
  var duration: Double
  var bounce: Double

  @State private var scale: Double = 1.0
  @State private var yOffset: Double = 0
  @State private var riseTask: DispatchWorkItem?
  @State private var settleTask: DispatchWorkItem?

  func body(content: Content) -> some View {
    content
      .scaleEffect(scale)
      .offset(y: yOffset)
      .onChange(of: trigger) { _, newValue in
        guard newValue != nil else { return }
        riseTask?.cancel()
        settleTask?.cancel()

        let up = DispatchWorkItem {
          withAnimation(.spring(duration: rise, bounce: 0.2)) {
            scale = peak
            yOffset = -lift
          }
        }
        let down = DispatchWorkItem {
          withAnimation(.spring(duration: duration, bounce: bounce)) {
            scale = 1.0
            yOffset = 0
          }
        }
        riseTask = up
        settleTask = down
        let delay = max(0, distance * stagger)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: up)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay + rise, execute: down)
      }
  }
}
