<div align="center">

<img src="assets/logo.png" alt="SageThumbs 2K" width="112" />

# SageThumbs 2K

### Real thumbnails where Windows shows a blank icon.

A **Windows 11** shell extension that adds Explorer thumbnails, a right-click image toolkit and Quick preview for files Windows can't show. It is a **crash-isolated**, clean-room Rust rebuild of the original [SageThumbs](https://github.com/raspopov/SageThumbs), which has not been developed since 2019.

[![Windows 11](https://img.shields.io/badge/Windows%2011-0078D6?logo=windows11&logoColor=white)](#-install)
[![Built with Rust](https://img.shields.io/badge/Rust-DEA584?logo=rust&logoColor=222)](#-how-it-works)
![Formats](https://img.shields.io/badge/formats-464-2ea44f)
[![Latest release](https://img.shields.io/github/v/release/LunarWerxs/SageThumbs-2k?sort=semver)](https://github.com/LunarWerxs/SageThumbs-2k/releases)
[![License](https://img.shields.io/badge/license-PolyForm%20Noncommercial-orange)](#-license)
[![Discord](https://img.shields.io/badge/Discord-join_the_community-5865F2?logo=discord&logoColor=white)](https://discord.gg/PsWpeNUzhk)

<a href="https://sourceforge.net/projects/sagethumbs-2k/"><img src="https://a.fsdn.com/con/app/syndication/badge_img_direct/oss-rising-star/oss-rising-star/?variant_id=sf" alt="SourceForge Rising Star award" width="110" /></a>

[**⬇ Download**](https://github.com/LunarWerxs/SageThumbs-2k/releases) · [Website](https://sagethumbs.lunarwerx.com/) · [Features](#-features) · [Formats](#-supported-formats) · [FAQ](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md) · [Changelog](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/CHANGELOG.md)

<br/>

<img src="assets/screenshots/settings.gif" alt="SageThumbs 2K Settings in dark mode showing each group of controls and the search box" width="600" />
&nbsp;
<img src="assets/screenshots/preview2.png" alt="The SageThumbs 2K right-click menu: convert, resize, combine to PDF/CBZ, OCR, set as wallpaper and more" width="200" />

<br/>

<h2>Note from the Developer</h2>

<blockquote>
  <p>
    <strong>Edit:</strong> Due to unexpectedly high time/tokens to keep pushing updates, we added an honor system requiring corporate users to obtain a license , apparently zero of you use this for business... <strong>Jennifer lawrence "oh, ok, sure" meme</strong>. Fine, "keep your secrets", as a compromise, a few of the off-topic features now exist behind a paywall to fund development. Show your support, it's what keeps the base free.
  </p>
</blockquote>

<br/>

<img src="assets/screenshots/convert.png" alt="The SageThumbs 2K Convert dialog: batch convert to JPG/PNG/WebP with resize, quality and output-folder options" width="500" />

<br/><br/>

<img src="assets/screenshots/preview-collage.png" alt="SageThumbs 2K Quick preview, opened by pressing Space in Explorer: a rendered Markdown document, an email showing its headers and attachment list, a shaded 3D-print model, and a syntax-highlighted source file, side by side" width="840" />

<br/><br/>

<img src="assets/screenshots/preview-quicklook.png" alt="SageThumbs 2K Quick preview showing a Rust source file with syntax highlighting, line numbers and the caption toolbar" width="840" />

<br/><br/>

<img src="assets/screenshots/preview-pdf.png" alt="SageThumbs 2K Quick preview as a PDF viewer: continuous scrolling through a multi-page document, a clickable page-thumbnail strip, and Ctrl+F text search that jumped to the matching page" width="840" />

</div>

SageThumbs 2K is for anyone whose folders show blank icons: RAW shooters, Photoshop users, and comic and ebook collectors. The current source tree registers 464 file extensions, including camera RAW, Photoshop PSD, HEIC/AVIF, video, ebooks and comics. **Free for home use.** Work use needs a licence: US$5 a month or US$50 a year per PC, as the [website](https://sagethumbs.lunarwerx.com/) states.

---

## TL;DR

- 🖼️ Explorer thumbnail support spans **464 registered file extensions**, including camera RAW, Photoshop, HEIC/AVIF, **video (MKV, WebM, MP4, MOV…)**, JPEG-XR, MS Office, DjVu, ebooks & comics, 3D-print files, and the obscure long tail.
- ☁️ **Works in OneDrive, Synology Drive and other cloud folders**, where Windows normally asks only the cloud app for thumbnails. Online-only files are never downloaded just to draw one.
- 🛡️ **A corrupt or malicious file can't crash Explorer**: runs out-of-process, panic-guarded, with a sandboxed decoder.
- ⚡ **Fast even on huge files**: camera RAW thumbnails come from the embedded preview instead of a slow demosaic (3–13× quicker), multi-gigabyte Photoshop files and archives are read straight off the disk, and no file is allowed to hang a folder.
- 🧰 **Right-click toolkit:** convert, resize, lossless rotate, combine-to-PDF/CBZ, system-wide eyedropper, OCR, and more; all non-destructive, and **multi-file jobs run in parallel across every core**.
- 👁️ **Press Space to preview** any file, QuickLook-style: **video & audio play**, code is **syntax-highlighted**, Markdown renders, PDFs page, and **email**, **SQLite databases** and **3D models** open read-only. Works in Explorer, on the Desktop, in **[Everything](https://www.voidtools.com/) search results**, and inside any app's **Open/Save dialog**.
- 🔤 **Copy text off your screen**: drag a region and the words land on your clipboard, in an editable window so you can fix a misread. Uses Windows' own recognizer, so it adds nothing to the download.
- 🎛️ **Make the menu yours**: **drag-reorder** (and show/hide) every right-click entry *and* its dividers; the context menu mirrors your layout exactly.
- 🎨 **Responsive Settings** groups related controls together. Press **Ctrl+F** to find a setting on any page. Resize the window to collapse the sidebar to icons, or give file lists more space. Includes light and dark themes and **36 languages**.
- 🦀 100% clean-room **Rust**, **free for personal use** ([PolyForm Noncommercial](#-license)); no GFL.

> **[Download the installer →](https://github.com/LunarWerxs/SageThumbs-2k/releases)** Two clicks and your File Explorer just... works.

---

## Notes from the Developer

> I'm a huge fan of SageThumbs. There are 4 things I always install on a new build, Chrome, XnShell, Everything and SageThumbs. Having noticed multiple system crashes from SageThumbs recently and no update in almost a decade, I decided it was time to right this injustice...
>
> After about a week, and an embarrassing amount of tokens, we now have a ground-up, rust native, alternative that now supports hundreds of formats, extensive red teaming, obsessively optimized for speed with carefully audited packaging, dozens of iterations through UI/UX for simplicity, menu editors, a color picker, screenshot tool, etc.
>
> Please tell your friends, star the repo and if you find anything broken, please let me know.

---

## The story

The original **SageThumbs** was a Windows legend. It made Explorer show thumbnails for *hundreds* of formats nothing else could. Then it stopped: no updates since 2019, built on the proprietary, frozen **GFL** library.

**SageThumbs 2K rebuilds it from scratch in safe Rust** (a maintained decode pipeline, real crash isolation, and a native Windows 11 look) while keeping the one thing that made it great: **thumbnails for the files nothing else will show.**

---

## ✨ Features

|  |  |
|---|---|
| 🖼️ **464 extensions** | Camera RAW (Canon/Nikon/Sony/Fuji/…), PSD, GIMP XCF, DICOM, OpenEXR, FITS, HEIC/AVIF, JPEG-2000/XL/**XR**, Targa, SGI, and more |
| 📚 **Ebooks & comics** | EPUB, MOBI/AZW (Kindle), FB2, CBZ/CB7/CBR/CBT: real covers in Explorer (a native-Rust [DarkThumbs](https://github.com/fire-eggs/DarkThumbs) port). Plain ZIP/RAR/7Z archives within the configured file-size limit get a contact-sheet thumbnail of the images inside, too |
| 🎨 **Art / CAD / 3D / design** | PSD/PSB, Affinity, Clip Studio, Krita, OpenRaster, Blender, 3MF, FreeCAD, G-code, **SketchUp, Rhino, AutoCAD DWG, 3ds Max, Adobe XD, InDesign, Visio, CorelDRAW, Fusion 360 (.f3d)**: preview pulled straight from inside the file (no host app needed) |
| 📄 **DjVu** | Pure-Rust, zero-GPL decode via [`djvu-rs`](https://crates.io/crates/djvu-rs); scanned books show their text |
| 🔊 **Docs & audio** | PDF first page, Microsoft Office (Word/Excel/PowerPoint) & OpenDocument, and album art for MP3/FLAC/Ogg/Opus/M4A/**WMA**/**DSF (DSD)**/… (WMA/ASF and DSD/.dsf via hand-rolled parsers; `lofty` can't read either) |
| 👁️ **Space-bar preview** | Tap **Space** in Explorer or on the Desktop for an instant full-size preview of any supported format, plus **video & audio playback**, **wrapped text and code** with syntax highlighting and zoom, **rendered Markdown**, a **PDF viewer** with page thumbnails and **Ctrl+F search**, **font specimens**, **archive listings**, **SQLite databases** and **email** (read-only), a **hex dump** for anything else, **Save (Ctrl+S)**, **Print (Ctrl+P)**, **←/→ folder browsing** and **double-click (or F11) full-screen**. The gear opens five common preferences and **More**. Enable Quick preview in Settings to get started. |
| 🧰 **Right-click toolkit** | Convert (29 targets) with an optional **watermark**, resize, shrink-for-email, **lossless** JPEG rotate/flip, combine→PDF/CBZ (or a **searchable PDF** with an invisible OCR text layer), batch rename from EXIF/tags **or from a pattern you write**, eyedropper, set-as-folder-icon, **set as wallpaper (Fill · Fit · Span · …) or lock screen**, OCR, strip metadata, upload & copy the link (it shows when the link expires), **copy as data URI**. A batch that partly fails can be **retried for just the files that failed** |
| ⚡ **Parallel batch** | Multi-file Convert / Resize / Rotate / Strip and Combine-to-PDF fan out across **all CPU cores** (6–15× faster): a tiny dependency-free scoped thread pool, no rayon bloat in the shell DLL |
| 🎛️ **Make the menu yours** | The Settings "Menu items" list lets you **drag-reorder** every right-click entry *and* its group dividers: the menu mirrors your layout exactly (WYSIWYG). Tick items off to hide them, or hit **Reset order** for the default |
| 🤖 **CLI + MCP server** | `st2k.exe`: `thumbnail · convert · batch · rotate · ocr · pdf · cbz · …` as a scriptable/AI-agent toolbox (`st2k --mcp`); **`batch`** parallel-processes whole folders in one process. The MCP server adds **`view`** (decode any supported format to a PNG block so an AI agent can *see* the file) and **`compress`** tools |
| 📇 **Details pane & columns** | An **IPropertyStore** handler surfaces image dimensions, EXIF camera info and audio tags in Explorer's Details pane, hover tooltips, and sortable/groupable columns where the file supplies those details. Read-only and panic-isolated, like the thumbnailer |
| 🎨 **Colour management** | Embedded **ICC** profiles and wide-gamut images (**Display P3 / Adobe RGB**) render in correct sRGB instead of over-saturated; AVIF/HEIC read their `colr` box (incl. the iPhone-HEIC CICP Display-P3 signal), and **CMYK JPEGs** are colour-managed through their embedded profile; pure-Rust, no C deps |
| 🔧 **Repair file associations** | One button in **Settings ▸ Diagnostics** re-registers SageThumbs for every enabled format when another app has hijacked the thumbnails, then clears the thumbnail cache. An opt-in **Take control from other apps** switch beside it overrides other programs' thumbnail and preview handlers for your account (undone by turning it off) |
| 🛡️ **Crash-isolated** | Out-of-process, `catch_unwind` under `panic = "abort"`, sandboxed ImageMagick child (CPU-time budget + kill-timeout), decompression-bomb guards |
| 🌗 **Native Windows settings** | Use **Ctrl+F** to search across all categories. The sidebar collapses for smaller windows. Choose light mode, dark mode or the system setting. Available in 36 languages. |
| 🔤 **Screen OCR** | **Copy text (OCR)** from the screenshot editor (**Ctrl+T**), the Quick preview **…** menu, the tray or a global hotkey: drag a region and the words land on your clipboard *and* in an editable window, so a misread is fixable before you paste |
| 💬 **Send feedback** | A box in the About card mails a suggestion, bug report or format request straight to the developer: no GitHub account, no email address required (leave one only if you want a reply), just a tick promising you are not being a jerk. A failed send puts your text on the clipboard so nothing is lost |
| ⌨️ **Keyboard & screen readers** | The Quick preview's caption toolbar and video controls are reachable with **Tab**, walked with the arrow keys and pressed with Enter or Space, with a visible focus ring; **Escape** returns to the content. Every category in the Settings nav rail reports its name and selected state, so Narrator and NVDA announce where you are |
| 🔍 **True transparency** | Real premultiplied-ARGB alpha, so Explorer shows the folder background through a transparent PNG instead of a baked-in grey grid. Prefer the classic look? One switch puts the checkerboard back |
| 🔲 **Your corner, per file type** | Choose what sits in each thumbnail's corner (Windows' file-type icon, the SageThumbs format mark, or nothing) separately for every format from Settings ▸ File types. PSD can keep Photoshop's icon while PNG and JPEG show the mark |

### Sync recipes between PCs

Enable Settings Sync in **Data & Backup**. Saving or deleting a recipe queues a sync for the next Settings session. The recipe name, format, compression, resize options, filename suffix, size-based filename tags, metadata preference and watermark layout travel together. Keep private information out of recipe names. Destination paths and watermark images stay local. Choose missing files and folders in Convert, then save the recipe on that PC. For example, enter `Web` in **Suffix** to turn `photo.png` into `photo (Web).jpg`. Review the planned output paths before converting. If two PCs edit a recipe offline, the local version gets a numbered name when the edits conflict. An edit wins over a simultaneous deletion.

### Background tasks

**SageThumbs 2K Background** hosts tray shortcuts and the cloud thumbnail watcher in one session. Exit from the tray stops shortcuts. Cloud monitoring remains available until you disable cloud thumbnails. Update checks can also run as temporary tasks.

### Make a video contact sheet

Open a video in Quick preview and press **Ctrl+Shift+T**. The first sheet shows four evenly spaced frames. Use **2 × 2** to restore that layout at any time. Pick a frame to jump to that moment, **Copy** the sheet or **Save sheet as PNG**. To customize it, choose up to four rows and four columns, set the frame size, timestamp precision and frame spacing, then click **Apply**. For a closer look at the middle of a clip, choose **½×** spacing. For specific moments enter one percentage per frame, such as `10 30 60 90`. See the [feature guide](docs/FEATURES.md) for details.

### Pick and compare photos in Quick preview

1. Press **Space** on a local photo and open **File actions**. Press **P** to pick or **X** to reject. Press the same key again to clear a mark, or **Ctrl+Z** to undo. Rejecting a photo leaves it on disk.
2. Press **B** to compare two photos side by side. Use **←** and **→** to change the second photo and **V** to switch the active pane. Press **B** again to return to the folder. Press **R** to review picks or **Shift+R** to review rejects.
3. Use **Ctrl+Shift+P** to copy picks to a folder, or **Ctrl+Shift+E** to open supported picks in **Convert**. Only the picked photos enter the batch.

Marks normally disappear when Quick preview closes. **Ctrl+Shift+M** saves the active folder’s picks and rejects to a new local `.st2k-review` file. Open a photo in the same folder and press **Ctrl+Shift+O** to restore it. Missing, changed or already marked photos are skipped.

### Reuse an export or capture setup

- In **Convert…**, choose a format, size, watermark, metadata options and destination. Type a name in **Recipe** and click **Save**. Next time, right-click an Explorer selection and open **Convert into** to choose a recipe. Check the output paths and numbered copies, then click **Convert** to start. Originals stay untouched. **Convert…** lists every saved recipe.
- Open **Screenshot files → Screenshot presets** in Settings or **Screenshot presets** in the tray to create, edit, duplicate or delete up to 12 named setups on this PC. Choose the capture mode, region, destination, format, filename pattern and an optional dedicated shortcut. Select a name in the tray to restore that setup for the main shortcut. A dedicated shortcut acts immediately and leaves your main shortcut unchanged.
- **Ctrl+F** in Settings finds the relevant page by action name. Try **Convert picks**, **Recipe** or **Screenshot presets**.

<div align="center">
<img src="assets/screenshots/preview1.png" alt="Windows Explorer showing real thumbnails for camera RAW, PSD, AVIF, OpenEXR, JPEG-XL, comics and more" width="840" />
</div>

---

## SageThumbs 2K vs Icaros, MysticThumbs and original SageThumbs

For a video library, Icaros lets you choose where to sample each clip. MysticThumbs gives you per-image control over transparency. SageThumbs 2K is for mixed folders where you want to find a file by its thumbnail, preview it with **Space** and convert the selection in Explorer.

### File Explorer thumbnails

| Windows tool | Examples in a folder | Explorer options |
|---|---|---|
| [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#formats) | RAW, PSD, HEIC, video, EPUB, CBZ and 3D models | Choose the corner icon for each file type and cap the size of files to decode. |
| [Icaros](https://github.com/Xanashi/Icaros) | FFmpeg video thumbnails, including MKV and FLV, plus embedded album art | Pick a video frame by offset, prefer cover art or configure a separate thumbnail cache. |
| [MysticThumbs](https://mysticcoder.net/MysticThumbsFeatures) | [Photoshop, camera RAW, HEIC and DDS textures](https://mysticcoder.net/MysticThumbsFormats) | Set a background for transparency or override the thumbnail settings for one image. |
| [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | Images decoded by GFL, with optional XnView plug-ins | Right-click to see the image in the menu. |
| [Microsoft PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/file-explorer) | SVG, PDF, G-code and STL thumbnails | Enable thumbnail handlers separately from the Preview pane. |

### Quick preview and file actions

| Windows tool | How to inspect a file | What to do next |
|---|---|---|
| [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#quick-preview) | Press Space for images, video, PDFs, code and SQLite tables. | Batch convert or resize from Explorer. Capture, annotate and copy text with OCR. |
| [MysticThumbs](https://mysticcoder.net/MysticThumbsFeatures) | Press Space for QuickView on enabled images. | Adjust the view, copy to the clipboard or convert an image. |
| [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | Right-click for an image preview. | Convert an image, copy it or set it as wallpaper. |
| [Microsoft PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/peek) | Use the Peek shortcut (Space by default). | Use [Image Resizer or Text Extractor](https://learn.microsoft.com/en-us/windows/powertoys/) for resizing and OCR. |
| [QuickLook](https://github.com/QL-Win/QuickLook) | Select a file and press Space. | Add viewer plug-ins for more file types. |

**What's free in SageThumbs 2K?** Personal use includes thumbnails and right-click conversion and resizing. Quick preview, screenshots and OCR require Supporter or Business after the trial. Paid work requires [Business](https://sagethumbs.lunarwerx.com/#pricing).

<sub>Checked December 14, 2026 against the linked project documentation. Examples are selective. Vendors count formats and file extensions differently. [Compare on the website](https://sagethumbs.lunarwerx.com/#compare).</sub>

## 🧹 One install, a whole stack gone

Browse a folder, convert a batch or strip metadata locally without signing in. Here’s how the tools in the installer fit together.

| Instead of installing... | You already have it |
|---|---|
| A **thumbnail or codec pack** (MysticThumbs, FastPictureViewer, Icaros) | Thumbnails for **hundreds of formats**, crash-isolated |
| A **preview-pane** add-on | A large **preview handler** in the reading pane and Open dialogs |
| A **Space-bar preview** app (QuickLook, Seer) | **Tap Space** for an instant full-size preview |
| An **EXIF viewer** (ExifToolGUI, Opanda IExif) | EXIF, GPS and audio tags as **sortable Explorer columns** |
| A **batch converter** (XnConvert, IrfanView) | Right-click **Convert** to ~29 formats, batched across every core |
| A **resizer** (PowerToys Image Resizer) | Right-click **Resize** presets and **Shrink for email** |
| **jpegtran**, or IrfanView's lossless-rotate plugin | **Lossless JPEG rotate / flip** |
| A **color picker** (PowerToys, Just Color Picker) | A **system-wide eyedropper** with a 10x loupe |
| A **metadata scrubber** (ExifCleaner, BatchPurifier) | Right-click **Strip metadata**, ICC profile kept |
| A **screenshot + annotate** app (ShareX, Greenshot, Snagit) | Region or window **capture** with a delay, annotations and quick-save. Click outside a selection to clear it or drag outside to draw a new one. **Ctrl+Z** restores the previous selection and annotations. |
| An **OCR** tool (Capture2Text, PowerToys Text Extractor) | **Copy text** off a file or any region of the screen; tables keep their columns |
| An **image uploader** (ShareX, Imgur apps) | **Upload (copy link)** to a keyless host, no account |
| A **PDF / CBZ maker** (PDF24, manual 7-Zip) | **Combine into PDF** or **CBZ** |
| **ImageMagick** for scripts and AI agents | `st2k.exe`: a full CLI **and an MCP server** |

**Screenshot history** is off by default. Open **Settings > Screenshot files > Screenshot history**, use the tray menu or press **Ctrl+H** before selecting a region. The history checkbox takes effect immediately. To change the retention period or storage limit, enter the new values and click **Apply** beside the limits. Copied and saved captures appear six at a time. Select a thumbnail to edit, copy, save as PNG, pin or delete. The editor opens a scaled copy if a capture exceeds your current display area, after confirmation.

History stays in `%LOCALAPPDATA%\SageThumbs2K\CaptureHistory`. Regular local exports are referenced, so moved, changed or missing files may become unavailable. Clipboard-only captures, HDR captures and exports that cannot be referenced locally get a private SDR PNG. Cancelled captures and OCR or upload actions are excluded. The gallery checks limits when opened, when settings change and on new entries. Defaults are 14 days and 256 MiB. Pinned entries survive automatic cleanup and count toward the limit. Turning history off stops new entries. **Clear all** also removes pins and keeps your exported files.

**Tap to edit, hold to save.** In **Settings → Screenshots**, enable the capture hotkey and choose a **Hold shortcut** action. Tap **Ctrl+Print Screen** (or your chosen shortcut) to edit. Hold the full shortcut for 0.6 seconds to save one fresh capture to the folder under **Screenshot files → Set save folder…**. The default folder is the Desktop. Holding leaves the clipboard alone. You can still have Ctrl+S ask where to save.

- **Save full screen** includes all connected displays.
- **Save last region** follows your most recent completed selection while the hotkey helper is running.
- **Save fixed region** lets you choose an area on the first hold. Save or copy that selection to remember it on this PC. Other captures leave it in place. Use **Reset fixed region** to choose again.

If the selected area is missing or the display layout has changed, the editor opens so you can choose again. **Off** keeps the original immediate editor shortcut and is the default.

**One optional background helper** handles hotkeys, Space-bar preview and watching cloud folders. Ordinary file thumbnails work without the tray icon.

<sub>Fine print: a few exotic formats lean on codecs already in Windows (WIC) or the bundled ImageMagick; SageThumbs 2K wires them into Explorer. Several tools above are free too; the point is one install instead of a dozen.</sub>

---

## ⭐ Like it? Help it grow

Built in the open by one person, free for personal use, no ads; Supporter adds Quick preview, the screenshot tool, OCR, settings sync and the AI assistant tools. If SageThumbs 2K earns a spot on your "install on every new PC" list, a few seconds of support goes a *long* way:

- ⭐ **[Star the repo](https://github.com/LunarWerxs/SageThumbs-2k)**: the single biggest signal that this is worth maintaining.
- 📝 **[Leave a review on SourceForge](https://sourceforge.net/projects/sagethumbs-2k/)**: helps people find a thumbnailer they can actually trust.
- 👍 **[Like it on AlternativeTo](https://alternativeto.net/software/sagethumbs-2k/about/)**: surfaces it for everyone searching for a SageThumbs / DarkThumbs alternative.

Hit a bug, or a format that won't thumbnail? **[Open an issue](https://github.com/LunarWerxs/SageThumbs-2k/issues)**, that helps just as much.

---

## 📦 Install

1. **[Download `SageThumbs2K-Setup-<version>.exe`](https://github.com/LunarWerxs/SageThumbs-2k/releases)** and run it.
2. That's it: open any folder of exotic images.

- There is **one payload**: the bundled ImageMagick engine is always installed, so every
  supported format works out of the box. (Older releases offered a cut-down "Compact" choice
  that dropped it; upgrading replaces that with the complete engine.)
- **ARM64** ships as a separate `SageThumbs2K-Setup-<ver>-arm64.exe` for Windows on
  Arm, running natively rather than emulated, with the same engine as x64, so format
  coverage is identical on both.

> The installer registers a classic shell extension via `regsvr32` and trusts a self-signed cert for the Win11 modern menu. It's a *classic* extension by design (not an MSIX sandbox) because it spawns ImageMagick as a subprocess.

> **First run / SmartScreen:** every release since 3.0.0 is code-signed by LUNARWERX LLC (right-click the installer, Properties, Digital Signatures). A brand-new signed release can still meet a blue **"Windows protected your PC"** screen while it builds download reputation: click **More info → Run anyway**. Every line of the code is right here for you to inspect.

### Installer vs. portable zip

Prefer nothing touching the registry outside your own account, or can't run an installer at all? Grab the **portable zip** from the same [releases page](https://github.com/LunarWerxs/SageThumbs-2k/releases) instead. It covers most of the app, but not quite everything:

| | Installer | Portable zip |
|---|---|---|
| Explorer thumbnails | ✅ | ✅ (per-user, no admin) |
| Classic right-click menu | ✅ | ✅ (per-user, no admin) |
| Settings, Convert/Resize, Quick preview, screenshots, OCR, eyedropper, CLI | ✅ | ✅ |
| Explorer **preview pane** | ✅ | ❌ |
| **Details pane** (columns, EXIF/tags) | ✅ | ❌ |
| Modern Windows 11 right-click menu | ✅ | ❌ |

The three ❌ rows all need machine-wide registration, which is exactly what the portable zip is built to avoid. If you want those too, use the installer.

A portable copy never sets itself to start with Windows, since that would outlive its folder. To have its tray helper (screenshot hotkeys, Quick preview's Space key) start when you sign in, put a shortcut in your Startup folder (`shell:startup`) whose target ends in `--screenshot-daemon`, for example `"D:\Apps\SageThumbs2K\SageThumbs2K.exe" --screenshot-daemon`. Without that argument the shortcut opens Settings. Thumbnails need nothing running.

---

## 🦀 How it works

```
IThumbnailProvider  →  runs in Explorer's isolated dllhost surrogate
        │  (first tier that decodes wins; SVG detected up front → resvg)
   image crate  →  WIC (OS codecs)  →  ImageMagick (sandboxed child)  →  headerless-Targa
  (safe Rust)      HEIC/RAW            the obscure long tail             fallback
  AVIF: our own decoder (container + colour code, rav1d for AV1) in a throwaway child
        │
        ▼   premultiplied-BGRA top-down DIB  →  Explorer (real alpha)
```

One DLL exposes three COM coclasses: the thumbnail provider, the modern `IExplorerCommand` menu, and a classic `IContextMenu` fallback. Settings live in `HKCU\Software\SageThumbs2K`.

---

## 🛠 Built like it matters

Most thumbnail handlers are a weekend hack. This one's been put through the wringer:

- **Crash-proof by design**: a malformed file can't take down Explorer.
- **Zero runtime dependencies**, pure memory-safe Rust core, installs clean every time.
- **Zero-warning linting, supply-chain audits, fuzzing, Miri, and a full test + render-regression suite** gate every release.
- **Hardened against hostile input** and code-signed by LUNARWERX LLC on every release.
- **Color-managed** (ICC/wide-gamut → sRGB) and **obsessively tuned** for speed, size, and a native feel.

---

## 🗂 Supported formats

<details open>
<summary><strong>464 extensions</strong> across Image, RAW, Ebook/comics, Document, Audio, Video and Archive</summary>

- **RAW**: 3fr, arw, cr2/cr3/crw, dng, erf, iiq, mef, mrw, nef/nrw, orf, pef, raf, rw2, sr2/srw, x3f, …
- **Pro / scientific**: dcm (DICOM), dpx, cin, exr, fits, hdr, pfm
- **Photoshop / paint**: psd/psb, xcf, **gbr/gih/pat** (GIMP brushes and patterns), **psp/pspimage** (Paint Shop Pro), **iff/ilbm/lbm** (Amiga ILBM / Deluxe Paint), pcx, miff, cut
- **Design samples** include Photoshop swatches and color tables (aco, act), GIMP palettes and gradients (gpl, ggr), JASC or RIFF palettes (pal), LibreOffice color tables (soc), Krita palettes (kpl), Sketch palettes (sketchpalette) and Procreate swatches (swatches).
- **Embroidery and textures** include the embedded preview icons in Brother PES and PEC files and supported 2D RGB or BC textures in PowerVR v3 (pvr). PVRTC textures are unsupported.
- **Common + modern**: png, jpg, gif, bmp, tiff, webp, heic/heif, avif, jp2, jxl, **jxr/wdp/hdp** (JPEG XR / HD Photo), **dds** (game textures: every block format BC1 to BC7, HDR BC6H included, decoded natively), **vtf/ktx/ktx2** (Valve and Khronos textures, including the first layer and face of supported 8-bit or BC1–BC7 KTX 2 textures without supercompression), **six/sixel** (terminal graphics), avifs, ico, tga, qoi, svg
- **Vector & metafile**: svg/svgz, wmf, emf/emz, **swf** (Adobe Flash movies)
- **Ebook & comics**: epub, mobi/azw/azw3, **prc** (Mobipocket), fb2/fbz, cbz/cb7/cbr/cbt
- **Project / design / CAD**: psd, afphoto/afdesign/afpub, clip, kra, ora, **pxo** (Pixelorama), **aseprite/ase** (Aseprite, rendered), **spla** (SpriteLoop, rendered), **sldprt/sldasm/slddrw** (SolidWorks), **mcworld/mctemplate/mcpack/mcaddon** (Minecraft Bedrock), blend, 3mf, fcstd (plus FreeCAD's fcbak/fcstd1 backups), gcode, **bgcode** (PrusaSlicer binary), **eps** (embedded raster preview only), **sketch, procreate** (digital art), **skp** (SketchUp), **skm/layout** (saved SketchUp material and LayOut previews only), **3dm** (Rhino), **dwg** (AutoCAD), **max** (3ds Max), **c4d** (Cinema 4D), **xd** (Adobe XD), **cdr/cdt/cmx** (CorelDRAW / Corel Exchange), **dxf** (AutoCAD preview), **xmind** (mind maps), **nupkg/vsix/appx/msix/appxbundle/msixbundle/crx** (package and extension icons)
- **Retro**: **pi1–pi3/pc1–pc3** (Atari ST DEGAS), **tny/tn1–tn3** (Atari ST Tiny), **koa/kla/fli** (Commodore 64), **ham/sham** (Amiga HAM), wbmp, otb, mtv, aai, avs, hrz, xwd, Sun raster, all read natively
- **Icons**: ico, cur, **ani** (animated cursors), **icns** (Apple)
- **Docs & audio**: pdf, **doc/docx/docm, xls/xlsx/xlsm/xlsb, ppt/pptx/pptm/ppsx** (MS Office), odt/ods/odp, **key/pages/numbers** (Apple iWork), **indd/indt** (InDesign), **vsd/vsdx/vsdm/vstx/vssx** (Visio), **pub** (Publisher), djvu, **txt/md/json/xml/log/csv/ini/reg/rtf/nfo/diz** (text, off by default) + mp3/flac/ogg/opus/m4a/wma/**dsf** (DSD)/ape/…
- **Source text** thumbnails are off by default. Enable text thumbnails to see the opening lines of html, htm, xhtml, css, yaml, yml, toml, jsonl, jsonc, sql, srt, vtt, tsv and rst files. HTML thumbnails show the source without running the page.
- **Video**: mkv/mk3d/webm, mp4/m4v/lrv/mov, avi, wmv, flv, mpg/mpeg/m1v/m2v/mpv/mp2v/m2p, vob, 3gp/3g2, ts/m2ts/mts/m2t/trp, ogv, divx, …: a representative frame (30% in by default, adjustable in Settings) via the OS **Media Foundation** codecs, plus **FLV** (VP6 / Sorenson Spark), **HDR VP9** (Profile 2/3, 10- and 12-bit), **MPEG-1/2** (VideoCD-era `.mpg`, bare `.m1v`/`.m2v`, DVD-style `.vob`, and MPEG-2 inside `.ts`/`.m2ts`/`.mts` recordings), **Apple ProRes** (422 Proxy to 4444 XQ, with transparency), **Hap**, **Resolume DXV3**, **QuickTime Animation** and PNG/TIFF-frame `.mov` decoded by SageThumbs itself in a short-lived helper process

*(PostScript without an embedded raster preview and font-only ImageMagick coders are excluded for safety; PDF uses the in-box OS renderer. Video frames normally come from Windows' own Media Foundation codecs. Where Windows has no codec (FLV's VP6 and Sorenson Spark, VP9 Profile 2/3 HDR, 10-bit H.264, MPEG-1/2 in program, elementary and transport streams, and in `.mov` files Apple ProRes, Hap, Resolume DXV3, QuickTime Animation and PNG/TIFF frames), SageThumbs decodes the frame itself in a separate short-lived process, so a corrupt file costs one thumbnail rather than disturbing Explorer. Anything neither side can decode keeps its default icon.)*

</details>

---

## FAQ

<details>
<summary><b>Is SageThumbs 2K free?</b></summary>

Yes, for personal use, under the [PolyForm Noncommercial License 1.0.0](#-license): thumbnails,
Explorer's preview pane and the right-click menu (its OCR items aside).
**Supporter** (home use, **US$2 a month** or **US$20 a year**) adds Quick preview (press Space on any file), the screenshot tool, OCR, settings sync across PCs and the tools AI assistants use;
each one has a free 14-day trial that starts only when you choose **Start free trial**, no card or sign-up, and the Business subscription below includes all five. Commercial
use needs a Business license per Windows installation ([Terms of Service](https://terms.connections.icu/public/terms/sagethumbs-2k)). It is a subscription: **US$5 a month** or **US$50 a year**, per installation. It covers that installation for as long as the subscription is paid. Paying for one month covers one month; it does not buy a permanent licence. When it ends, that installation is no longer licensed for commercial use, and SageThumbs 2K asks for a key again. **To start the free 7-day business trial, choose Business when the installer asks:** every feature works for 7 days with no key, account or card. It includes commercial (work) use, every Supporter feature, priority support, and every paid feature added later. Home use stays free and keeps updating. Security fixes reach every licensed installation. Subscribe [yearly](https://go.lunarwerx.com/sagethumbs/buy) or [monthly](https://go.lunarwerx.com/sagethumbs/buy/monthly); manage or cancel at [go.lunarwerx.com/sagethumbs/manage](https://go.lunarwerx.com/sagethumbs/manage)
(the checkout page calls what it emails you a "redemption code"; that is the seat key below,
same thing). For volume or site licenses, purchase orders or bank transfer,
[request a quote](https://github.com/LunarWerxs/SageThumbs-2k/issues/new?template=licence_quote.yml).
A business license comes as a seat key (`esk_...`); redeem it under
**Settings ▸ Licence** and the app takes it from there. The installer asks whether a copy is
for personal or business use. A copy installed as Personal can switch to Business at any time:
**Settings ▸ Licence ▸ Start 7-day business trial** (Windows asks an administrator to confirm).
Going back to Personal needs a reinstall, there's no toggle for it in Settings. A portable copy has no installer to ask, and counts as business use as soon
as a key is redeemed on it. A business copy starts its 7-day trial with every feature; after
that it asks for a key for 3 more days, then thumbnails, previews, the Details pane and the
right-click menu stop on that computer until one is entered. Once a key is in, the license check runs quietly in the background and
tolerates being offline for about a week. Personal use has no ads and no paywall, just a single
free download built and maintained by one person.

</details>

<details>
<summary><b>What are the system requirements?</b></summary>

Windows 10 or 11, 64-bit. It ships as a native x64 installer, plus a separately built native ARM64
installer for Windows on Arm with the same format coverage. There's also a portable zip for
per-user use with no admin rights. No other software is required: the installer bundles
everything it needs, including the ImageMagick engine used for the more obscure formats.

</details>

<details>
<summary><b>Does it replace File Explorer, or install its own file browser?</b></summary>

Neither. It's a shell extension that plugs into the existing File Explorer: same windows, same
navigation, just real thumbnails, a right-click toolkit, and a Space-bar preview added on top.
Nothing about how you browse files changes.

</details>

<details>
<summary><b>Why did Windows or my antivirus flag the installer?</b></summary>

**3.0 and later are code-signed by LUNARWERX LLC** through Azure Artifact Signing, every
installer, the shell extension, the app and the command-line tool. Right-click the file,
Properties, Digital Signatures, and the signer is there to check. The signature is what removes
the machine-learning "unknown binary" verdicts that releases up to 2.5 collected.

Scanners that judge what a program *does* while it installs (Kaspersky's among them) are a
separate case. Since 3.7.1 setup no longer writes itself into the Windows Run list, creates its
scheduled tasks through `schtasks.exe`, or ends Explorer to restart it. Measured on 2026-10-08,
every 3.7.1 file, both installers included, had 0 detections on VirusTotal, Kaspersky clean.

Releases before 3.0 were unsigned, and every release is a brand-new file the world has never
seen. That is a *reputation* verdict, not a finding about the code, and the detection names
say so themselves: Microsoft's `Wacatac.B!ml` ends in `!ml`, its own marker for "a
machine-learning model guessed"; Fortinet reports `PossibleThreat`; Rising reports
`Undefined`; Skyhigh reports `BehavesLike`. None of them claims to have recognised anything
specific.

Two measurements, taken on 2026-08-31 on the unsigned builds, if you would rather not take our
word for it. They are dated on purpose: these numbers move, which is the entire point being
made.

- **The count moves on its own, with no change to the software.** A freshly built installer,
  the same product, scanned the same day: **2 of 71** engines. The published build of that
  identical version, four days and a few hundred downloads later: **9 of 71**. Same program,
  same code, engines simply score a file more as it circulates. Older releases settle back
  down again (1.2.2 sits at 1 of 75).
- **Removing half the installer changes nothing.** We built a variant with the entire bundled
  ImageMagick engine stripped out, halving the download, and scanned both within ten minutes of
  each other: 2 of 71 with it, 3 of 70 without. The size and contents are not what is being
  scored.

Every release is code-signed by LUNARWERX LLC and lists each file's SHA-256, so you can check
that the file you downloaded is the one published. For the current engine ratio and the exact
detection names, look that SHA-256 up on VirusTotal rather than trusting one popup's opinion.

If your antivirus quarantines it, reporting it as a false positive to *your* vendor genuinely
helps, those reports are what clear it for everyone else using that product, and since 3.0
there is a signed publisher for them to attach it to.

SmartScreen's "Windows protected your PC" screen is a separate thing: it is a no-history-yet
reputation prompt rather than a malware verdict, and a signature does not silence it on day
one. Reputation is earned per publisher over downloads, so it can still appear for a while
after 3.0. Click **More info**, then **Run anyway**.

</details>

<details>
<summary><b>How is it different from the original SageThumbs, or a tool like MysticThumbs?</b></summary>

Nikolay Raspopov's original SageThumbs uses GFL and offers image previews and conversion from the right-click menu. SageThumbs 2K is an independent Rust implementation with video and ebook thumbnails, batch tools and an optional Space-bar preview. [Compare Explorer features and shortcuts](#sagethumbs-2k-vs-icaros-mysticthumbs-and-original-sagethumbs).

</details>

<details>
<summary><b>Does the Space-bar preview work with the Everything search tool?</b></summary>

Yes, both Everything 1.4 and 1.5, installed or portable. Click a result first, since Space typed
into the search box just types a space. If Everything itself runs as administrator, Windows
blocks the keypress from reaching any normal program; binding a hotkey with Ctrl, Alt, or Shift
in Settings works around that, because Windows delivers hotkeys differently than typed keys.

</details>

<details>
<summary><b>How many formats does it support, and can more be added?</b></summary>

The current source tree registers 464 extensions across seven categories, including opt-in text and embedded previews. Run
`st2k formats` to see the count for your installed build. We consider additions that can be
read without a heavy dependency. Many project files already contain a preview image that is
cheap to extract. Request one through Send Feedback in the app or a GitHub issue.

</details>

## 📜 License

**[PolyForm Noncommercial License 1.0.0](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/.github/LICENSE.md)**: free to use, modify, and share for any **noncommercial** purpose. **Commercial use requires a separate license** ([Terms of Service](https://terms.connections.icu/public/terms/sagethumbs-2k)), per Windows installation. It is a subscription: **US$5 a month** or **US$50 a year**, per installation. It covers that installation for as long as the subscription is paid. Paying for one month covers one month; it does not buy a permanent licence. When it ends, that installation is no longer licensed for commercial use, and SageThumbs 2K asks for a key again. It includes commercial (work) use, every Supporter feature, priority support, and every paid feature added later. Security fixes reach every licensed installation. Subscribe [yearly](https://go.lunarwerx.com/sagethumbs/buy) or [monthly](https://go.lunarwerx.com/sagethumbs/buy/monthly) (card via Stripe; one key per installation is emailed to the address used at checkout, usually within a few minutes; check spam or junk, and if it has not arrived use **Send feedback** in the app's About box). It comes as a seat key (`esk_...`), redeemed under **Settings ▸ Licence**. For volume or site licences, purchase orders or bank transfer, [request a quote](https://github.com/LunarWerxs/SageThumbs-2k/issues/new?template=licence_quote.yml). The installer asks Personal or Business up front and that choice only changes by reinstalling. To start the free 7-day business trial, choose Business when the installer asks: every feature works for 7 days with no key, account or card, then 3 days of reminders, then thumbnails, previews, the Details pane and the right-click menu stop on that computer until a key is entered; once it is, the background license check tolerates about a week offline. © 2026 Lunarwerx.

SageThumbs 2K is a **clean-room rewrite**, **not** a derivative of the GPLv2 C++ original, and it uses **no GFL**. Every decoder is pure-Rust or an OS codec (RAR/CBR comics use the pure-Rust [`rars`](https://crates.io/crates/rars) crate, no proprietary UnRAR), so the project's own code is entirely original and its dependencies are permissively licensed, which is what lets us license it as we choose. The optional bundled ImageMagick (for the exotic long tail) ships under its own permissive license and runs only as a sandboxed subprocess.

## 🙏 Credits

A from-scratch successor to Nikolay Raspopov's original **[SageThumbs](https://github.com/raspopov/SageThumbs)** (2004–2019, GPLv2, now unmaintained), rebuilt clean-room in Rust, with our thanks for the classic that inspired it. Built on [image-rs](https://github.com/image-rs/image), [resvg](https://github.com/linebender/resvg), [windows-rs](https://github.com/microsoft/windows-rs), [djvu-rs](https://crates.io/crates/djvu-rs), and [ImageMagick](https://imagemagick.org/).

With thanks to the projects that shaped specific features:

- [**DarkThumbs**](https://github.com/fire-eggs/DarkThumbs): the model for the ebook & comic cover thumbnails (EPUB / MOBI / FB2 / CBZ…).
- [**Flameshot**](https://flameshot.org/): inspiration for the screenshot capture + annotation flow.
- [**XnShell / XnView**](https://www.xnview.com/): inspiration for the right-click image toolkit and shell-menu UX.
- [**Calibre**](https://calibre-ebook.com/): reference for ebook formats and cover extraction.

<div align="center">

Made by [LunarWerx Studios](https://lunarwerx.com): also see [RepoYeti](https://repoyeti.com), [QuickDictate](https://quickdictate.lunarwerx.com), and [WatchArr](https://watcharr.lunarwerx.com).

<sub>Made with 🦀 for people who have too many weird files.</sub>
</div>

## ⭐ Star history

<a href="https://www.star-history.com/?repos=lunarwerxs%2Fsagethumbs-2k&type=date&legend=bottom-right"><img src="https://api.star-history.com/svg?repos=lunarwerxs%2Fsagethumbs-2k&type=Date&theme=dark&legend=bottom-right" width="100%" alt="SageThumbs 2K GitHub stars over time"></a>
