<div align="center">

<img src="assets/logo.png" alt="SageThumbs 2K" width="112" />

# SageThumbs 2K

### See your files before you open them.

See RAW photos, Photoshop files, comics and 3D models in Windows 11 File Explorer. Right-click images to convert or resize them in batches.

[![Windows 11](https://img.shields.io/badge/Windows%2011-0078D6?logo=windows11&logoColor=white)](#-install)
[![Built with Rust](https://img.shields.io/badge/Rust-DEA584?logo=rust&logoColor=222)](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/ABOUT.md)
![Formats](https://img.shields.io/badge/formats-464-2ea44f)
[![Latest release](https://img.shields.io/github/v/release/LunarWerxs/SageThumbs-2k?sort=semver)](https://github.com/LunarWerxs/SageThumbs-2k/releases)
[![License](https://img.shields.io/badge/license-PolyForm%20Noncommercial-orange)](#-license)
[![Discord](https://img.shields.io/badge/Discord-join_the_community-5865F2?logo=discord&logoColor=white)](https://discord.gg/PsWpeNUzhk)

<a href="https://sourceforge.net/projects/sagethumbs-2k/"><img src="https://a.fsdn.com/con/app/syndication/badge_img_direct/oss-rising-star/oss-rising-star/?variant_id=sf" alt="SourceForge Rising Star award" width="110" /></a>

[**⬇ Download**](https://github.com/LunarWerxs/SageThumbs-2k/releases) · [Compare](#compare-windows-tools) · [Website](https://sagethumbs.lunarwerx.com/) · [Features](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FEATURES.md) · [Formats](https://sagethumbs.lunarwerx.com/#formats) · [FAQ](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md) · [Changelog](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/CHANGELOG.md)

**Free for personal use** · [Plans and licensing](#-license)

<img src="assets/screenshots/preview1.png" alt="File Explorer showing 28 photo, design, document and media thumbnails" width="840" />

</div>

## 📦 Install

1. [Download the Windows 11 installer](https://github.com/LunarWerxs/SageThumbs-2k/releases). Choose `SageThumbs2K-Setup-<version>.exe` for x64 or `SageThumbs2K-Setup-<version>-arm64.exe` for Windows on Arm.
2. Run setup and choose **Personal** or **Business**. Choose Business to start a free 7-day trial.
3. Open a folder in Explorer and switch to **Large icons** to see thumbnails.

<details>
<summary><b>Installer vs. portable zip</b></summary>

| | Installer | Portable zip |
|---|---|---|
| Explorer thumbnails | ✅ | ✅ (per-user, no admin) |
| Classic right-click menu | ✅ | ✅ (per-user, no admin) |
| Settings, Convert/Resize, Quick preview, screenshots, OCR, eyedropper, CLI | ✅ | ✅ |
| Explorer **preview pane** | ✅ | ❌ |
| **Details pane** (columns, EXIF/tags) | ✅ | ❌ |
| Modern Windows 11 right-click menu | ✅ | ❌ |

Extract the zip to its permanent folder and register the extension in **Settings → General**. Start the portable tray helper separately for Space and screenshot shortcuts. [Portable setup and troubleshooting](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#portable-version)

</details>

<a id="-features"></a>

## Try it in Explorer

- Select several images and **right-click → SageThumbs 2K → Convert** to choose a format and size.
- Press **Ctrl+F** in Settings to find a control.
- Enable **Quick preview** with Supporter or Business. Select a file and press **Space**. Use **←** and **→** to browse, **F11** for full screen and **Ctrl+F** to search a PDF.

<img src="assets/screenshots/settings.gif" alt="The compact Settings sidebar and the controls on each page" width="620" />
&nbsp;
<img src="assets/screenshots/preview2.png" alt="The complete SageThumbs 2K file menu, from Convert to Settings" width="150" />

<details>
<summary><b>See Convert and Quick preview</b></summary>

<img src="assets/screenshots/convert.png" alt="Convert with resize, watermark and metadata controls" width="500" />

<img src="assets/screenshots/preview-collage.png" alt="Quick preview displaying Markdown, email, a 3D model and source code" width="840" />

<img src="assets/screenshots/preview-quicklook.png" alt="Quick preview displaying a sample Rust file with syntax highlighting and line numbers" width="840" />

<img src="assets/screenshots/preview-pdf.png" alt="SageThumbs 2K Quick preview as a PDF viewer with continuous scrolling through a multi-page document, a clickable page-thumbnail strip, and Ctrl+F text search that jumped to the matching page" width="840" />

</details>

## Compare Windows tools

SageThumbs 2K 6.0 vs Icaros, MysticThumbs, original SageThumbs, PowerToys and QuickLook.

✅ Listed · ❌ Not listed · — Unconfirmed · ⭐ Highest count

<a id="-supported-formats"></a>

### Explorer thumbnails

| Feature | [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#formats) | [Icaros](https://github.com/Xanashi/Icaros) | [MysticThumbs](https://mysticcoder.net/MysticThumbsFormats) | [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/file-explorer) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Listed extensions | **464** ⭐ | — | 261 | 224 | 6 |
| Camera RAW extensions | 34 | — | **35** ⭐ | — | 0 |
| Video frames · MKV | ✅ | ✅ | ❌ | — | ❌ |
| Album art · FLAC | ✅ | ✅ | ❌ | — | ❌ |
| EPUB and CBZ covers | ✅ | ✅ | ✅ | — | ❌ |
| PDF and SVG | ✅ | — | ✅ | — | ✅ |
| STL and G-code | ✅ | — | ❌ | — | ✅ |
| Word · DOCX | ✅ | — | ✅ | — | ❌ |
| Textures · PVR | ✅ | — | ✅ | — | ❌ |

### Preview and file tools

| Feature | [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#quick-preview) | [MysticThumbs](https://mysticcoder.net/MysticThumbsFeatures) | [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/) | [QuickLook](https://github.com/QL-Win/QuickLook) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Space to preview | ✅ | ✅ | ❌ | ✅ | ✅ |
| Right-click conversion | ✅ | — | ✅ | — | ❌ |
| Batch resize | ✅ | — | ❌ | ✅ | ❌ |
| Copy text from screen | ✅ | ❌ | ❌ | ✅ | ❌ |
| Capture a region | ✅ | ❌ | ❌ | ❌ | ❌ |

<details>
<summary>Sources and counting method</summary>

Product names link to the feature lists checked in December 2026. The totals count distinct extensions before optional plug-ins. MysticThumbs lists numbered Blender backups separately. The original SageThumbs count covers GFL only. PowerToys counts only its Explorer thumbnail add-ons. Icaros supports configurable FFmpeg types.

A cross means the feature is absent from the cited list. A dash marks incomplete information. See also [Icaros cover support](https://github.com/Xanashi/Icaros/releases), [Peek](https://learn.microsoft.com/en-us/windows/powertoys/peek) and [Text Extractor](https://learn.microsoft.com/en-us/windows/powertoys/text-extractor).

</details>

## 📜 License

Free for noncommercial use. Business use requires a subscription per Windows installation.

<details>
<summary>Personal, Supporter and Business terms</summary>

- **Personal** includes free thumbnails, the Explorer preview pane and right-click tools such as Convert and Resize under the PolyForm Noncommercial License.
- **Supporter** costs **US$2 a month or US$20 a year** for home use. Quick preview, screenshots, OCR, settings sync and AI assistant tools each have a 14-day trial.
- **Business** requires an active subscription for commercial use per Windows installation. It includes all Supporter features and priority support. Subscribe for [US$5 a month](https://go.lunarwerx.com/sagethumbs/buy/monthly) or [US$50 a year](https://go.lunarwerx.com/sagethumbs/buy). Enter your key in **Settings → Licence**.

[Manage subscription](https://go.lunarwerx.com/sagethumbs/manage) · [Request a quote](https://github.com/LunarWerxs/SageThumbs-2k/issues/new?template=licence_quote.yml) · [Terms of Service](https://terms.connections.icu/public/terms/sagethumbs-2k)

</details>

<details>
<summary>PolyForm Noncommercial License 1.0.0</summary>

[Full text and required notices](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/.github/LICENSE.md)

</details>

<a id="faq"></a>

## Support

[FAQ and troubleshooting](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md) · [Report a bug](https://github.com/LunarWerxs/SageThumbs-2k/issues) · [Join Discord](https://discord.gg/PsWpeNUzhk) · [About the project](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/ABOUT.md)
