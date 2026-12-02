# Clarity

A clean, modern and consistent theme for the **Enlightenment** desktop. It comes in three color variants (**Black**, **Dark** and **Light**) and includes its own style for the panel, menus and desktop modules, with an optional **floating panel**.

<p align="center">
  <a href="https://www.youtube.com/watch?v=jmeLyTkE1G0">
    <img src="https://img.youtube.com/vi/jmeLyTkE1G0/maxresdefault.jpg" alt="Clarity video preview" width="100%">
  </a>
</p>

## Contents

- [Variants](#variants)
- [Preview](#preview)
- [Requirements](#requirements)
- [Building](#building)
- [Installation](#installation)
- [Color palette](#color-palette)
- [Credits](#credits)
- [Contributing](#contributing)

## Variants

| Variant | `build.sh` option | Description |
| :--- | :---: | :--- |
| **Dark** | `-d` | Dark gray tone. The main variant. |
| **Black** | `-b` | Darker backgrounds, close to black. |
| **Light** | `-l` | Light tone, with translucent panels. |

## Preview

### Panel

**Black**

![Black panel](assets/screenshots/shelf-black.png)

**Dark**

![Dark panel](assets/screenshots/shelf-dark.png)

**Light**

![Light panel](assets/screenshots/shelf-light.png)

### Modules

| Module | Black | Dark | Light |
| :--- | :---: | :---: | :---: |
| **Battery** | <img src="assets/screenshots/battery-black.png" width="220" alt="battery black"> | <img src="assets/screenshots/battery-dark.png" width="220" alt="battery dark"> | <img src="assets/screenshots/battery-light.png" width="220" alt="battery light"> |
| **Bluetooth** | <img src="assets/screenshots/bluetooth-black.png" width="220" alt="bluetooth black"> | <img src="assets/screenshots/bluetooth-dark.png" width="220" alt="bluetooth dark"> | <img src="assets/screenshots/bluetooth-light.png" width="220" alt="bluetooth light"> |
| **Brightness** | <img src="assets/screenshots/brightness-black.png" width="48" alt="brightness black"> | <img src="assets/screenshots/brightness-dark.png" width="48" alt="brightness dark"> | <img src="assets/screenshots/brightness-light.png" width="48" alt="brightness light"> |
| **Calendar and clock** | <img src="assets/screenshots/calendar-black.png" width="220" alt="calendar black"> | <img src="assets/screenshots/calendar-dark.png" width="220" alt="calendar dark"> | <img src="assets/screenshots/calendar-light.png" width="220" alt="calendar light"> |
| **Audio mixer** | <img src="assets/screenshots/mixer-black.png" width="220" alt="mixer black"> | <img src="assets/screenshots/mixer-dark.png" width="220" alt="mixer dark"> | <img src="assets/screenshots/mixer-light.png" width="220" alt="mixer light"> |
| **Music control** | <img src="assets/screenshots/musiccontrol-black.png" width="202" alt="musiccontrol black"> | <img src="assets/screenshots/musiccontrol-dark.png" width="202" alt="musiccontrol dark"> | <img src="assets/screenshots/musiccontrol-light.png" width="202" alt="musiccontrol light"> |
| **Network** | <img src="assets/screenshots/network-black.png" width="220" alt="network black"> | <img src="assets/screenshots/network-dark.png" width="220" alt="network dark"> | <img src="assets/screenshots/network-light.png" width="220" alt="network light"> |
| **Clipboard** | <img src="assets/screenshots/clipboard-black.png" width="220" alt="clipboard black"> | <img src="assets/screenshots/clipboard-dark.png" width="220" alt="clipboard dark"> | <img src="assets/screenshots/clipboard-light.png" width="220" alt="clipboard light"> |
| **System controls** | <img src="assets/screenshots/syscon-black.png" width="220" alt="syscon black"> | <img src="assets/screenshots/syscon-dark.png" width="220" alt="syscon dark"> | <img src="assets/screenshots/syscon-light.png" width="220" alt="syscon light"> |
| **Updates** | <img src="assets/screenshots/updates-black.png" width="220" alt="updates black"> | <img src="assets/screenshots/updates-dark.png" width="220" alt="updates dark"> | <img src="assets/screenshots/updates-light.png" width="220" alt="updates light"> |
| **Everything launcher** | <img src="assets/screenshots/everything-black.png" width="220" alt="everything black"> | <img src="assets/screenshots/everything-dark.png" width="220" alt="everything dark"> | <img src="assets/screenshots/everything-light.png" width="220" alt="everything light"> |

## Requirements

- Enlightenment **0.28** (the theme is based on the *Flat* theme from 0.27).
- The **EFL** libraries, which include the `edje_cc` tool used to build the theme.
- The **Roboto** font, which the theme uses as its typeface. On Debian: `sudo apt install fonts-roboto`.

## Building

1. Clone the repository:
   ```bash
   git clone https://github.com/angellof18/Clarity-theme.git
   cd Clarity-theme
   ```

2. Make the build script executable (if needed):
   ```bash
   chmod +x build.sh
   ```

3. Build the variant you want:
   ```bash
   ./build.sh -d      # Dark
   ./build.sh -b      # Black
   ./build.sh -l      # Light
   ```

### Options

| Option | Description |
| :---: | :--- |
| `-d` | Build the Dark variant. |
| `-b` | Build the Black variant. |
| `-l` | Build the Light variant. |
| `-f` | Build with the floating panel style. |
| `-logo NAME` | Choose the logo used on the menu button (for example, `debian`). |

Options can be combined. For example, the Black variant with the floating panel and the Debian logo:

```bash
./build.sh -b -f -logo debian
```

The result is a `Clarity-*.edj` file.

## Installation

1. Copy the generated `.edj` file to your themes folder:
   ```bash
   mkdir -p ~/.elementary/themes
   cp Clarity-*.edj ~/.elementary/themes/
   ```
2. In Enlightenment, open **Settings → Theme**.
3. Select **Clarity** and click **Apply**.

## Color palette

Clarity already defines the colors for each variant, so **you do not need to install the `Clarity-dark.pal` or `Clarity-light.pal` palettes**. To keep any other palette from interfering with the theme, select the empty palette:

1. After applying Clarity, open **Palette Editor**.
2. Click **Select palette**, choose **`Empty`** and click **Select**.

![Palette Editor with the Empty palette selected](assets/Palette.png)

## Credits

Clarity is based on Enlightenment's **Flat** theme, adapted to version 0.28 with its own design.

## Contributing

If you find a visual bug or have a suggestion, please open an issue. Pull requests are welcome too.
