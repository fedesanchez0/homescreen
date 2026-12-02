# Homescreen

<a href="https://bitrig.link/gh-homescreen"><img src="Documentation/Images/Badges/made-with-bitrig.svg" alt="Made with Bitrig" height="56"></a><a href="https://fsanchez.io"><img src="Documentation/Images/Badges/designed-by.svg" alt="Designed by Fede Sánchez" height="56"></a><a href="https://claude.com/claude-code"><img src="Documentation/Images/Badges/claude-code.svg" alt="In collaboration with Claude Code" height="56"></a>

<p align="center"><a href="Documentation/Media/iphone.mp4"><img src="Documentation/Media/iphone.gif" alt="The long-press sequence: the icons wiggle, Days Until and Sleep widgets land, Habits and Glass Photos cards stack on Sleep, and the stack opens into a photo grid" width="270"></a> <img src="Documentation/Media/iphone-home.png" alt="The Home Screen at rest: fifteen icons over the mesh-gradient wallpaper, a glass hint reading Touch and hold to start and Two-finger tap to tune everything, the Search pill and a glass dock" width="270"> <img src="Documentation/Media/iphone-tuner-general.png" alt="The Tuner sheet at half height, showing the icon sliders and its seven tabs" width="270"></p>

Homescreen is a motion study of the iPhone Home Screen, built in SwiftUI. It draws a four-column grid of icons over a live mesh-gradient wallpaper, with a Liquid Glass Search pill and dock. Long-press anywhere and it plays a 14-second edit-mode sequence: the icons wiggle, two widgets land and push the icons aside, the Sleep widget becomes a stack of cards, and the stack opens into a large photo grid.

About 140 of its sizes, springs, waits and colours are live parameters in the Tuner, a sheet you open with a two-finger tap. It runs on iPhone with iOS 26 or later.

## The long-press sequence

Each time the app opens, a hint between the icons and the Search pill lists both gestures: **Touch and hold to start** and **Two-finger tap to tune everything**. It goes away at the first long press. Hold anywhere on the Home Screen for 0.6 seconds, or on an icon for 0.5. The times below are from the long press, with the Tuner's default values. Tap anywhere, or Done, to leave edit mode early.

<table>
  <tr>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-edit-mode.png" alt="Edit mode: every icon has a minus badge, with Edit and Done buttons at the top" width="260"><br><b>Long press</b><br>Edit mode starts: the hint fades, the icons get minus badges, Edit and Done appear beside the Dynamic Island, and the status bar hides. The icons wiggle gently, then harder after 2 s.</td>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-days-until.png" alt="The Days Until widget in the top-left corner showing the WWDC26 artwork, with the icons moved down" width="260"><br><b>Days Until</b><br>At 4 s a small widget lands in the top-left corner, in place of the Days Until icon. The icons reflow around it, a ripple runs through the grid and the wiggle calms down. At 5.5 s it flips from the WWDC26 artwork to a 42-day countdown.</td>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-sleep.png" alt="The Sleep widget below Days Until, showing 8 hours 12 minutes asleep" width="260"><br><b>Sleep</b><br>At 6.3 s a medium Sleep widget arrives, and the Mela icon leaves the grid. A second later its night changes from Yesterday to Today, and the numbers roll over.</td>
  </tr>
  <tr>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-habits.png" alt="A green Meditate habit card stacked on the Sleep widget, marked complete" width="260"><br><b>Habits</b><br>At 8.3 s a Habits card is pushed onto Sleep as a stack. The stack dips and springs back, its rim flashes, and dots on the right count its cards. At 9.2 s Complete today gets tapped and the streak goes up.</td>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-glass-photos.png" alt="A black-and-white mountain photo card on top of the stack" width="260"><br><b>Glass Photos</b><br>At 10.1 s a Glass Photos card goes on top, and at 11 s the dots fade away.</td>
    <td width="33%" valign="top"><img src="Documentation/Media/iphone-photo-grid.png" alt="The settled Home Screen: Days Until and a large widget with a grid of nine black-and-white photos" width="260"><br><b>Photo grid</b><br>At 12 s the stack opens into a large widget, a grid of nine photos, with a bigger ripple, and the wiggle stops. Edit mode ends at 13.7 s. The widgets stay until the next long press, which starts again from the plain grid.</td>
  </tr>
</table>

You can tap the Days Until widget to flip it, and Complete today to mark the habit, whenever they're on screen. When widgets push icons past the sixth row, the rest continue on a second page.

## The Tuner

<p align="center"><img src="Documentation/Media/iphone-tuner-general.png" alt="The Tuner's General tab at half height over the Home Screen" width="270"> <img src="Documentation/Media/iphone-tuner-sequence.png" alt="The Tuner's Sequence tab at full height, with a card for each step" width="270"></p>

Tap anywhere with two fingers to open the Tuner. In Simulator, hold Option and click. The sheet has three heights, a strip, half and full, and its background is translucent, so you can watch the Home Screen change behind it as you drag a slider. Changes apply straight away and are saved, so they're still there next time you open the app.

The reset button at the top resets the tab you're on, and **Reset to Defaults** at the bottom runs every tab's reset. **Copy Current Values** puts the icon, grid, Search, dock and wiggle values on the clipboard, one `name = value` per line. It also prints them to the console and saves them as `tuner_values.txt` in the app's Documents folder.

| Tab | What it tunes |
| --- | --- |
| **General** | Icon shadow, size, corner radius, label size and gap. The grid's cell size, spacing and padding. The Search pill's size and the dock's corner, spacing, position and padding, each with clear or regular, light or dark glass. The wiggle. The reflow spring, the morph between icons and widgets, and the ripple (boost, lift, stagger, decay, settle, bounce and rise). How stack cards come in, how far the stack dips, its dots and halo, and the widget corner radius. Where the Edit and Done buttons sit. The wallpaper: its four colours, the shape of its dunes, blur, hue, brightness and saturation, the glow above the dock, and how it moves. |
| **Sequence** | One card per step of the long-press sequence: Long Press, Wiggle Builds, Small Widget, Widget Details, Stack Samples, and Expand and Finish. Each has its waits, durations, springs and wiggle amounts, and a curve: Spring, Smooth, Snappy, Ease In, Ease Out, Ease In Out or Linear. |
| **Wiggle** | Preview Wiggle, which wiggles the icons without starting the sequence, with the wiggle's amount and speed. Lower speed values move faster. |
| **Tasks** | Two padding sliders that nothing on screen uses yet. |
| **Surf** | The Sleep widget, drawn by `SurfSpotWidget`: its padding and the three colours of its gradient. |
| **Habits** | The Habits card: its padding and the two colours of its gradient. |
| **Photos** | The Glass Photos card: its padding and how dark the shade behind its caption is. |

## How it works

- **Layout.** [`HomeLayout`](App/HomeItem.swift) places everything on a four-column grid. Widgets claim their cells first (small 2 × 2, medium 4 × 2, large 4 × 4), and each icon whose cell is taken moves to the next free one, in reading order. A widget can stand in for an icon, which then leaves the grid: the Days Until icon for the Days Until widget, Mela for Sleep. Every item is placed by offset, so the whole grid moves as one spring.
- **Morph and ripple.** Widgets, and the icons they replace, come and go with a scale, blur and fade. Each change sends a ripple out from the widget: every item lifts and grows a little, later and less the farther away it is ([`RippleModifier`](App/ContentView.swift)).
- **Wiggle.** [`WiggleModifier`](App/AppIconView.swift) turns and nudges each icon with sine waves in a `TimelineView`. Every icon starts at its own phase, so they never move in step.
- **Stacks.** The Habits and Glass Photos cards ([`StackSampleWidget`](App/StackSampleWidget.swift)) are layered on top of the Sleep widget. A new card scales down into place with a blur while the stack dips, and the stack's rim and halo take the top card's colour.
- **Edit and Done.** They sit where iOS puts its own: centred on the Dynamic Island's line, which the app works out from the top safe area (`editBarCenterY` in [`ContentView.swift`](App/ContentView.swift)), with each button's centre 77 points from its edge.
- **Glass.** The Search pill, the hint, the dock and the Edit and Done buttons use SwiftUI's `glassEffect`. Widgets sit on UIKit's `UIGlassEffect` ([`UIKitGlassBackground`](App/UIKitGlassBackground.swift)), with a gradient rim blended with `.plusLighter`.
- **Wallpaper.** [`Wallpaper`](App/Wallpaper.swift) is a 4 × 5 `MeshGradient`. Its points and colours drift on sine waves, a blurred copy fades in toward the bottom, and a soft glow sits above the dock.
- **The sequence.** `runEditSequence()` in [`ContentView.swift`](App/ContentView.swift) adds up the Sequence tab's waits and schedules each step. Leaving edit mode cancels the steps that haven't run.
- **Two-finger tap.** [`TwoFingerTapGestureBridge`](App/TwoFingerTapGestureBridge.swift) adds a two-touch `UITapGestureRecognizer` to the window, so it works on top of every SwiftUI gesture in the app.
- **Tuner values.** Each value is an `@AppStorage` property, which is why changes apply at once and survive relaunches.

## Control Center controls

The app embeds a widget extension, [`Widget Extension/`](Widget%20Extension), with eight Control Center controls for tracking a baby's naps: Start Nap, White Noise and Night Light toggles, and buttons that log a feeding, a diaper change, a note, waking up and a bath. The log buttons open the app. The controls save what they record to `UserDefaults`, and nothing in the app reads it yet.

## Build and run

1. Open `Homescreen.xcodeproj` in Xcode, or the folder in Bitrig. It's built with Xcode 27.1 (iOS 27.1 SDK). The app runs on iPhone with iOS 26 or later.
2. Run the **Homescreen** scheme on an iPhone simulator or device.
3. To run on a device, set your development team. The bundle identifier is a placeholder, so change it to one of your own in both targets. The controls' `kind` strings in [`Widget Extension/`](Widget%20Extension) start with it too.

No packages or setup scripts are needed.

## Project layout

- `App/`: the app.
  - `ContentView.swift`: the Home Screen, the long-press sequence and the Tuner.
  - `HomeItem.swift`: the grid layout, the widget sizes and the stack cards.
  - `AppItem.swift`, `AppIconView.swift`, `IconArt.swift`: the icons, their labels and the wiggle.
  - `Wallpaper.swift`: the wallpaper.
  - `RetroWidget.swift` (Days Until), `SurfSpotWidget.swift` (Sleep), `HabitWidget.swift` (Habits), `StackSampleWidget.swift` and `GlassPhoto.swift` (Glass Photos).
  - `TwoFingerTapGestureBridge.swift`, `UIKitGlassBackground.swift`: bridges to UIKit.
  - `FaceTimeWidget.swift`: a FaceTime widget the sequence doesn't use.
  - `Resources/`: the app icons, the photos and the WWDC26 artwork.
- `Widget Extension/`: the Control Center controls.
- `Documentation/`: screenshots, video and badges.

## Known issues

- **Reset brings back older values.** A fresh install sets a tuned group of values once, at launch. The Tuner's reset buttons restore an older group, so after Reset to Defaults the ripple is stronger, the grid bounces less as it reflows, and the Sleep widget turns bright blue instead of navy. The General tab's reset also leaves the stack, widget corner, Edit bar and glass settings as they are.
- **Wallpaper sliders.** Until you move them, the wallpaper's sliders show different numbers from the ones it's drawn with. For example, Blob Size reads 280 while the glow is drawn at 220. Reset Wallpaper brings the two back in line.

## Acknowledgements

**Libraries.** Homescreen uses no third-party libraries or Swift packages, only Apple's frameworks (SwiftUI, UIKit, WidgetKit and App Intents).

**Images**

- **App icons.** The icons in [`App/Resources/Icons`](App/Resources/Icons) belong to their developers and are included for demonstration only: Fantastical, Things, Reeder, Mela, Pool, Haptic, Craft, Glass, Raindrop, Camera, Days Until and Bitrig, and Apple's Photos, Clock, Maps, TestFlight, Mail, Messages and Music.
- **WWDC26 artwork.** `App/Resources/wwdc.png`, on the front of the Days Until widget, is Apple's.
- **Photos.** The ten photos in [`App/Resources/Photos`](App/Resources/Photos) are from [Unsplash](https://unsplash.com), under the [Unsplash License](https://unsplash.com/license). Their metadata credits `unsplash3.jpeg` to Willian Matiola, and `unsplash5.jpeg` and `unsplash6.jpeg` to Michael Steverson. The titles, names and cameras on the Glass Photos card are sample text.

Apple, iPhone, TestFlight and WWDC are trademarks of Apple Inc. The other app names and icons are trademarks of their owners. This project isn't affiliated with or endorsed by Apple or any of them.

The badges come from the same set used in Fede Sánchez's other projects.

## Licence

Homescreen's code is released under the [MIT Licence](LICENSE). The licence doesn't cover the app icons, photos and Apple artwork in `App/Resources`, or the screenshots and video in `Documentation/Media`, which show them. They belong to their owners, listed under Acknowledgements.
