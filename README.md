# Food Catalog (Lab 02: Responsive Catalog UI)

A two-screen Flutter app that shows a food catalog from a local list of
`Product` objects. Tapping an item opens a detail screen. The app supports
light and dark Material 3 themes with a toggle.

## Layout choices and breakpoints

I used `LayoutBuilder` so the layout responds to the width the widget
actually receives, not the whole screen. Following the Material 3 window size
classes, the catalog shows a `ListView.builder` of `ProductTile`s below 600
px, a two-column `GridView.builder` of `ProductCard`s from 600 to 839 px, and
a three-column grid from 840 px up. A list suits narrow phone screens because
each row is easy to scan and tap, while a grid uses the extra width on tablets
and desktops. Builder constructors build items lazily, which keeps long lists
fast. Images use `AspectRatio` and `BoxFit.cover` so they do not stretch, and
every image has a `semanticLabel` for screen readers. Both themes are built
with `ColorScheme.fromSeed` using the same seed color, and widgets read colors
from `Theme.of(context).colorScheme` instead of hard-coded values.

## Screenshots

| List (under 600 px) | Two-column grid (600 to 839 px) |
|---|---|
| ![List](screenshots/list.png) | ![Two columns](screenshots/grid-2col.png) |

| Three-column grid (840 px and up) | Detail screen |
|---|---|
| ![Three columns](screenshots/grid-3col.png) | ![Detail](screenshots/detail.png) |

| Dark mode |
|---|
| ![Dark mode](screenshots/dark-mode.png) |

## Run the app

    flutter pub get
    flutter run -d chrome