<a href="https://sagethumbs.lunarwerx.com/"><img src="assets/readme.webp" alt="SageThumbs 2K: no more blank icons. File Explorer showing thumbnails" width="100%"></a>

# SageThumbs 2K

A Windows 11 and 10 shell extension that shows thumbnails for photos, camera RAW, Photoshop files, comics, ebooks, videos and 3D models in File Explorer. It covers 521 file types.

**[Download](https://github.com/LunarWerxs/SageThumbs-2k/releases/latest)** · [Website](https://sagethumbs.lunarwerx.com/) · [All formats](https://sagethumbs.lunarwerx.com/#formats) · [FAQ](#faq) · [Changelog](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/CHANGELOG.md)

[![Release](https://img.shields.io/github/v/release/LunarWerxs/SageThumbs-2k?sort=semver&color=2e7df6)](https://github.com/LunarWerxs/SageThumbs-2k/releases) [![Formats](https://img.shields.io/badge/formats-521-2e7df6)](https://sagethumbs.lunarwerx.com/#formats) [![Stars](https://img.shields.io/github/stars/LunarWerxs/SageThumbs-2k?color=f6b02e)](https://github.com/LunarWerxs/SageThumbs-2k/stargazers) [![SourceForge Rising Star](https://img.shields.io/badge/SourceForge-Rising_Star-ff6600)](https://sourceforge.net/projects/sagethumbs-2k/) [![Discord](https://img.shields.io/badge/Discord-join_the_community-5865F2?logo=discord&logoColor=white)](https://discord.gg/PsWpeNUzhk)

## TL;DR

- **Thumbnails for 521 file types**, right in File Explorer.
- **Convert, resize and organize** a whole selection from the right-click menu.
- **Press Space** to look inside a photo, a PDF, an email, a video or source code without opening an app.
- **Take screenshots, copy text out of pictures and pick a color** anywhere on the screen.
- **Your menu, your order.** Drag the commands around and hide the ones you never use.
- **Written in Rust** and kept apart from Explorer, so a broken file does not take Explorer down with it.
- **Free for personal use.** Quick preview, screenshots and OCR each have a 14-day trial. [Plans](#plans-and-free-trials)

## 📦 Install

1. [Download the latest release](https://github.com/LunarWerxs/SageThumbs-2k/releases/latest). Choose `SageThumbs2K-Setup-<version>.exe` for an Intel or AMD PC, or `SageThumbs2K-Setup-<version>-arm64.exe` for Windows on Arm.
2. Run the installer and choose **Personal** or **Business**. Both installers include the full set of decoders.
3. In File Explorer, open a folder and select **View → Large icons**. Right-click a file to try **SageThumbs 2K → Convert**.

**Upgrading?** Keep working if Windows still shows the old menu. It updates at your next sign-in. If setup offers to reopen separate folder windows, choose **Later** to keep your tabs as they are.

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

## ✨ Features

**Settings and the right-click menu** · Drag commands and dividers into the order you want, hide tools you never use and choose which commands appear for your files.

<p align="center"><img src="assets/screenshots/settings.gif" alt="Settings tour showing the compact sidebar, search and grouped controls" width="73%" />&nbsp;&nbsp;<img src="assets/screenshots/preview2.png" alt="SageThumbs 2K right-click menu with Convert, Resize, Copy, Combine and other file actions" width="21.8%" /></p>

| When you want to… | Try this |
| --- | --- |
| **Find the right photo** | See the embedded camera RAW preview, preserve transparency or add a checkerboard. Choose a format badge, the Windows icon or a clean corner for each file type. |
| **Browse cloud folders** | Show thumbnails for local files in OneDrive, Synology Drive and other synced folders. Online-only files stay online. |
| **Find a book or comic** | Pick a cover image, sort pages naturally, skip filler pages or show a contact sheet for an archive. |
| **See inside documents** | Use the Explorer preview pane. Show Office document excerpts when a saved thumbnail is missing, or inspect EXIF and tags in the Details pane. |
| **Prepare a batch of images** | Convert, resize, rotate, apply a watermark or remove metadata. Check the estimated output size before exporting. |
| **Fit an attachment limit** | Right-click and choose **Compress to size** to target a file size. Use **Shrink for email** for preset dimensions. |
| **Organize a folder** | Rename a selection with a pattern, sort files into folders, set a folder icon or combine pages into a PDF or CBZ comic. |
| **Grab a color** | Choose **Pick color** to sample a pixel anywhere on your screen. |
| **Check your work** | In Quick preview, browse photos, play audio or video, read email, inspect code and Markdown or search a PDF. |
| **Reuse text from a picture** | Run OCR on a file or a screen selection. Correct recognized words before copying, or combine scans into a searchable PDF. |

**Free for personal use** includes thumbnails, Explorer’s preview pane, conversion, resizing and file organization. Quick preview, screenshots and OCR each have a separate 14-day trial.

### Convert and Quick preview

<p align="center"><img src="assets/screenshots/convert.png" alt="Convert with resize, watermark and metadata controls" width="39%" />&nbsp;&nbsp;<img src="assets/screenshots/preview-collage.png" alt="Quick preview displaying Markdown, email, a 3D model and source code" width="56.3%" /></p>

<details>
<summary><b>Review photos, save picks and compare two images</b></summary>

Enable **Quick preview** in Settings. Select a file in Explorer, on the desktop, in [Everything](https://www.voidtools.com/) search results or in a standard Open or Save dialog. Press **Space**.

| Shortcut | Action |
| --- | --- |
| **←** / **→** · **F11** | Browse files or switch to full screen. |
| **B** · **Ctrl+B** | Compare with the next photo or choose a second one. |
| **P** · **X** · **Ctrl+Z** | Pick, reject or undo a mark. Rejecting a photo leaves the file untouched. |
| **R** · **Shift+R** | Show only picks or only rejects. |
| **Ctrl+Shift+M** · **Ctrl+Shift+O** | Save marks to a local `.st2k-review` file or reopen a saved review. |
| **Ctrl+Shift+P** · **Ctrl+Shift+E** | Copy picks to a folder or open them in Convert. |

Save the review before closing the viewer if you want to keep your marks.

</details>

<details>
<summary><b>Read code and search a PDF without opening an editor</b></summary>

Quick preview highlights source code and shows line numbers. In a PDF, press **Ctrl+F** to search or select a thumbnail to jump to a page.

<p align="center"><img src="assets/screenshots/preview-quicklook.png" alt="Quick preview with Rust syntax highlighting and line numbers" width="92%" /></p>
<p align="center"><img src="assets/screenshots/preview-pdf.png" alt="PDF preview showing a search result, continuous scrolling and the page sidebar" width="74%" /></p>

</details>

<details>
<summary><b>Set up tap or hold screenshots</b></summary>

1. Enable the shortcut in **Settings → Screenshots**. The default is **Ctrl+Print Screen**.
2. In **Hold shortcut**, select the full screen, last region or fixed region. Set the destination under **Screenshot files**.
3. Tap to select, crop and annotate. Hold for **0.6 seconds** to save automatically. If the region still needs a selection, the editor opens first.

Save up to 12 presets, recall them from the tray or turn on local capture history. In the editor, **Ctrl+C** copies and **Ctrl+S** saves.

</details>

[All features and shortcuts](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FEATURES.md) · [Report a bug or request a format](https://github.com/LunarWerxs/SageThumbs-2k/issues)

## Notes from the Developer

> I'm a huge fan of SageThumbs. There are 4 things I always install on a new build, Chrome, XnShell, Everything and SageThumbs. Having noticed multiple system crashes from SageThumbs recently and no update in almost a decade, I decided it was time to right this injustice...
>
> After an embarrassing amount of tokens and a lot of ongoing work, we now have a ground-up, Rust-native alternative that supports hundreds of formats, extensive red teaming, obsessively optimized for speed with carefully audited packaging, dozens of iterations through UI/UX for simplicity, menu editors, a color picker, screenshot tool, etc.
>
> Please tell your friends, star the repo and if you find anything broken, please let me know.

<blockquote>
  <p>
    <strong>Edit:</strong> Due to unexpectedly high time/tokens to keep pushing updates, we added an honor system requiring corporate users to obtain a license, apparently zero of you use this for business... <strong>Jennifer lawrence "oh, ok, sure" meme</strong>. Fine, "keep your secrets", as a compromise, a few of the off-topic features now exist behind a paywall to fund development. Show your support, it's what keeps the base free.
  </p>
</blockquote>

## What's new in 7.0

<details>
<summary>What changed in 7.0</summary>

- **521 supported extensions — zero new dependencies.** Added pure-Rust decoders and previewers for **Bink 1 (`.bik`)** and **Smacker (`.smk`)** game video plus 22 creative, game-dev, and homebrew formats: Blizzard `.blp`, Unreal Engine `.uasset`, Adobe Substance 3D `.sbsar`, MagicaVoxel `.vox`, PaintTool SAI v2 `.sai2`, Figma `.fig`, PureRef `.pur`, Pyxel Edit `.pyxel`, Photoshop brushes `.abr`, Silhouette Studio `.studio3`, OpenImageIO `.tx`, Autodesk FLIC `.flc`, IES light profiles `.ies`, `.cube` LUTs, MuseScore `.mscz`, Standard MIDI `.mid`/`.midi`, Quake/GoldSrc/Doom `.wad`, Nintendo DS `.nds`, Switch `.nro`, 3DS `.3dsx`, and Sony PSP `.pbp`.
- **Tabbed Convert Studio and Resize Studio.** Redesigned dialogs with presets, single-dimension and custom resize, and a keep-aspect toggle.
- **SFX & large-archive Quick preview.** Browse file listings inside PE self-extracting archives and multi-hundred-megabyte RAR/7z archives using seekable header reads.
- **Sharper Clip Studio (`.clip`) previews.** Renders the full-resolution canvas when a file’s embedded `CanvasPreview` is downscaled, with stronger guards across ORA, XD, PDN, and preview-only formats.
- **Faster screenshot capture.** New tap-copy mode, hold-to-draw shortcut, optional window-under-cursor highlight, and auto-copy after 1–3 strokes.
- **Faster end to end.** SIMD alpha/compositing/checkerboard routines, multi-threaded COM thumbnail pool, zero-staleness registry caches, sequential capped reads, and tighter LZX installer compression.

[All changes in 7.0](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/CHANGELOG.md) · [Plans and free trials](#plans-and-free-trials)

</details>

## Compare Windows tools

<details>
<summary>SageThumbs 2K beside the other Windows tools</summary>

✅ Listed · ❌ Not listed · ⭐ Highest count

### Explorer thumbnails

| Feature | [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#formats) | [Icaros](https://github.com/Xanashi/Icaros/releases/tag/v3.3.6) | [MysticThumbs](https://mysticcoder.net/MysticThumbsFormats) | [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/file-explorer) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Listed extensions | **521** ⭐ | 98 | 261 | 224 | 6 |
| Camera RAW extensions | **36** ⭐ | 0 | 35 | 29 | 0 |
| Video frames · MKV | ✅ | ✅ | ❌ | ❌ | ❌ |
| Album art · FLAC | ✅ | ✅ | ❌ | ❌ | ❌ |
| EPUB and CBZ covers | ✅ | ✅ | ✅ | ❌ | ❌ |
| PDF | ✅ | ❌ | ✅ | ✅¹ | ✅ |
| SVG | ✅ | ❌ | ✅ | ❌ | ✅ |
| STL and G-code | ✅ | ❌ | ❌ | ❌ | ✅ |
| Word · DOCX | ✅ | ❌ | ✅ | ❌ | ❌ |
| Textures · PVR | ✅ | ❌ | ✅ | ❌ | ❌ |

¹ Original SageThumbs lists PDF but disables it by default.

### Preview and file tools

| Feature | [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#quick-preview) | [MysticThumbs](https://mysticcoder.net/MysticThumbsFeatures) | [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) | [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/) | [QuickLook](https://github.com/QL-Win/QuickLook) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Space to preview | ✅ | ✅ | ❌ | ✅ | ✅ |
| Right-click conversion | ✅ | ✅ | ✅ | ❌ | ❌ |
| Batch resize | ✅ | ❌ | ❌ | ✅ | ❌ |
| Copy text from screen | ✅ | ❌ | ❌ | ✅ | ❌ |
| Capture a region | ✅ | ❌ | ❌ | ✅ | ❌ |

Quick preview, screenshots and OCR in SageThumbs 2K require Supporter or Business after the trial.

<details>
<summary>Sources and counting method</summary>

December 2026. We counted distinct filename extensions in each product’s own lists, excluding third-party plug-ins. Several extensions can represent the same format. The stars mark the largest listed counts. We checked feature lists and registration data, without timing competing products.

- [SageThumbs 2K](https://sagethumbs.lunarwerx.com/#formats) reports registered extensions through `st2k formats`.
- [Icaros 3.3.6](https://github.com/Xanashi/Icaros/releases/tag/v3.3.6) includes 98 distinct extensions across its thumbnail presets, including PSD. You can add other FFmpeg types manually.
- [MysticThumbs](https://mysticcoder.net/MysticThumbsFormats) lists 32 numbered Blender backups separately. Its [Explorer menu](https://mysticcoder.net/mysticthumbshelp/topics/idh-shellcontextmenu.htm) offers conversion. Thumbnail scaling differs from resizing the original images in a batch.
- [Original SageThumbs](https://sourceforge.net/projects/sagethumbs/) uses the GFL library. Its [bundled readers](https://github.com/raspopov/SageThumbs/blob/2a6823ae885fc27ebbf8df8510ec7a5157480027/gfl/libW/libgfl340.dll) account for 27 camera RAW extensions plus CRW and K25. Its [default exclusions](https://github.com/raspopov/SageThumbs/blob/2a6823ae885fc27ebbf8df8510ec7a5157480027/SageThumbs/SageThumbs.cpp#L344) include PDF.
- [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/file-explorer) adds six Explorer thumbnail types. [Peek](https://learn.microsoft.com/en-us/windows/powertoys/peek), [Text Extractor](https://learn.microsoft.com/en-us/windows/powertoys/text-extractor) and [ZoomIt](https://learn.microsoft.com/en-us/windows/powertoys/zoomit) cover previews, OCR and region capture. [Image Resizer](https://learn.microsoft.com/en-us/windows/powertoys/image-resizer) uses a fallback encoder when it cannot save the original format. The conversion row requires choosing a target format from Explorer.
- [QuickLook](https://github.com/QL-Win/QuickLook/wiki/Supported-File-Types) covers Space-bar previews. The file tools table counts built-in actions.

</details>

</details>

## 🗂 Supported formats

<details>
<summary>Every file type, by kind</summary>

[Search all 521 extensions](https://sagethumbs.lunarwerx.com/#formats) or expand the groups below. A thumbnail may come from an embedded preview, cover art, a video frame or a rendered page.

<details>
<summary><b>Images, design, textures and 3D (340)</b> · PSD, PSB, HEIC, AVIF, EXR, SVG, PVR, STL</summary>

`3dm` `3dsx` `3mf` `a3d` `aai` `abr` `aco` `act` `af` `afdesign` `afphoto` `afpub` `aftemplate` `ai` `ait` `ani` `apk` `apkm` `apks` `apng` `appx` `appxbundle` `ase` `aseprite` `asm` `avci` `avif` `avifs` `avs` `bgcode` `blend` `blend1` `blend10` `blend11` `blend12` `blend13`

`blend14` `blend15` `blend16` `blend17` `blend18` `blend19` `blend2` `blend20` `blend21` `blend22` `blend23` `blend24` `blend25` `blend26` `blend27` `blend28` `blend29` `blend3` `blend30` `blend31` `blend32` `blend4` `blend5` `blend6` `blend7` `blend8` `blend9` `blp` `bmp` `btf` `bw` `c4d` `cal` `cals` `catpart` `catproduct`

`cdr` `cdt` `cdw` `cin` `clip` `cmx` `crx` `cube` `cur` `cut` `cxr` `dcm` `dcx` `dds` `dgn` `dib` `dicom` `dpx` `drawcraft` `dst` `dwg` `dxf` `dxt1` `dxt5` `emb` `emf` `emg` `emz` `eps` `epsf` `exp` `exr` `f3d` `farbfeld` `fcbak` `fcstd`

`fcstd1` `ff` `fig` `fits` `fl32` `flc` `fli` `frw` `fts` `gbr` `gco` `gcode` `ggr` `gif` `gih` `glb` `gltf` `gpl` `grb` `ham` `hdp` `hdr` `hdri` `heic` `heics` `heif` `heifs` `hif` `hrz` `iam` `icb` `icns` `ico` `icon` `idw` `ies`

`iff` `ilbm` `im1` `im24` `im32` `im8` `int` `inta` `ipa` `ipt` `j2c` `j2k` `jef` `jfi` `jfif` `jif` `jng` `jnx` `jp2` `jpc` `jpe` `jpeg` `jpf` `jpg` `jpm` `jps` `jpx` `jxl` `jxr` `kla` `koa` `kpl` `kra` `ktx` `ktx2` `layout`

`lbm` `livp` `m3d` `mac` `mat` `max` `mcaddon` `mcpack` `mctemplate` `mcworld` `mdp` `miff` `mng` `mpo` `msix` `msixbundle` `mtv` `nds` `neo` `nro` `nupkg` `obj` `ora` `otb` `pal` `pam` `pat` `pbm` `pbp` `pc1` `pc2` `pc3` `pcd` `pcraft` `pcx` `pdb`

`pdd` `pdn` `pec` `pes` `pfm` `pgm` `pgx` `ph` `phm` `pi1` `pi2` `pi3` `pic` `pix` `pjp` `pjpeg` `ply` `pmd` `pmx` `png` `pnm` `ppm` `procreate` `prt` `psb` `psd` `psdt` `psp` `pspbrush` `pspframe` `pspimage` `pspmask` `pspselection` `pspshape` `psptube` `ptif`

`pur` `pvr` `pwp` `pxo` `pyxel` `qoi` `ras` `rfa` `rgb` `rgba` `rgbe` `rla` `rle` `rnp` `rvt` `sai2` `sbsar` `scr` `sct` `sew` `sf3` `sfw` `sgi` `sham` `six` `sixel` `skb` `sketch` `sketchpalette` `skm` `skp` `sldasm` `slddrw` `sldprt` `soc` `spla`

`spw` `stl` `studio3` `sun` `svg` `svgz` `swatches` `swf` `tf8` `tga` `thm` `tif` `tiff` `tiff64` `tim` `tm2` `tn1` `tn2` `tn3` `tny` `tpic` `tub` `tx` `uasset` `vda` `vectorcraft` `vicar` `viff` `vips` `vox` `vp3` `vrm` `vsix` `vst` `vtf` `wad`

`wbmp` `wdp` `webp` `wmf` `wmp` `wmz` `wpg` `xapk` `xbm` `xcf` `xd` `xpm` `xv` `xwd` `xxx` `xyze`

</details>

<details>
<summary><b>Camera RAW (36)</b> · CR3, ARW, NEF, DNG, RAF</summary>

`3fr` `arw` `bay` `cap` `cr2` `cr3` `crw` `dcr` `dcs` `dng` `drf` `erf` `fff` `iiq` `k25` `kdc` `mdc` `mef` `mos` `mrw` `nef` `nrw` `orf` `ori` `pef` `ptx` `pxn` `raf` `rmf` `rw2` `rwl` `sr2` `srf` `srw` `sti` `x3f`

</details>

<details>
<summary><b>Documents and presentations (77)</b> · PDF, DOCX, XLSX, PPTX, DjVu</summary>

`css` `csv` `diz` `djv` `djvu` `doc` `docm` `docx` `dot` `dotm` `dotx` `ggb` `htm` `html` `hwp` `hwpx` `indd` `indt` `ini` `json` `jsonc` `jsonl` `key` `log` `md` `mscz` `nfo` `numbers` `odf` `odg` `odp` `ods` `odt` `otg` `otp` `ots`

`ott` `pages` `pdf` `pot` `potm` `potx` `pps` `ppsm` `ppsx` `ppt` `pptm` `pptx` `pub` `reg` `rst` `rtf` `sql` `srt` `thmx` `toml` `tsv` `txt` `vsd` `vsdm` `vsdx` `vssx` `vstx` `vtt` `xhtml` `xls` `xlsb` `xlsm` `xlsx` `xlt` `xltm` `xltx`

`xmind` `xml` `xps` `yaml` `yml`

</details>

<details>
<summary><b>Video (32)</b> · MKV, WebM, MP4, MOV, BIK, SMK</summary>

`3g2` `3gp` `asf` `avi` `bik` `divx` `f4v` `flv` `lrv` `m1v` `m2p` `m2t` `m2ts` `m2v` `m4v` `mk3d` `mkv` `mov` `mp2v` `mp4` `mpeg` `mpg` `mpv` `mts` `ogv` `qt` `smk` `trp` `ts` `vob` `webm` `wmv`

</details>

<details>
<summary><b>Audio (21)</b> · MP3, FLAC, M4A, OGG, MIDI</summary>

`aac` `aif` `aifc` `aiff` `ape` `dff` `dsf` `flac` `m4a` `m4b` `mid` `midi` `mp3` `mpc` `oga` `ogg` `opus` `spx` `wav` `wma` `wv`

</details>

<details>
<summary><b>Ebooks and comics (12)</b> · EPUB, MOBI, CBZ, CBR</summary>

`azw` `azw3` `cb7` `cbr` `cbt` `cbz` `epub` `fb2` `fbz` `mobi` `phz` `prc`

</details>

<details>
<summary><b>Archives (3)</b> · 7Z, RAR, ZIP</summary>

`7z` `rar` `zip`

</details>

</details>

## 🦀 How it works

<details>
<summary>The parts, and what happens when a file is broken</summary>

SageThumbs 2K is a clean-room Rust successor to the original SageThumbs. It registers with Windows so thumbnails appear in the folders and file dialogs you already use. Explorer asks for a picture at the size it needs.

<details>
<summary><b>Decoders, color management and large files</b></summary>

- **Photos and artwork.** The provider can read embedded previews in RAW, PSD and PSB files. It uses ICC profiles to map colors to sRGB and preserves transparency.
- **Windows integration.** Windows hosts the thumbnail provider in an isolated process. The menu integrates with both the modern Windows 11 menu and **Show more options**.
- **Decoding.** The pipeline uses Rust decoders, Windows Imaging Component codecs and a bundled ImageMagick worker. SVG uses resvg. Some types depend on the codecs installed on your PC.
- **Large and damaged files.** Read limits and timeouts bound the work for a thumbnail. When a decoder cannot produce a picture, Windows can fall back to an icon.

[Technical details](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FEATURES.md) · [Project background](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/ABOUT.md)

</details>

<details>
<summary><b>Command line, automation and accessibility</b></summary>

Run `st2k formats` to see the list on your PC, `st2k formats --json` for scripts or `st2k --help` for commands. The command line is free for personal use. The optional MCP server for AI tools starts with `st2k --mcp` and is part of Supporter and Business.

Settings has **36 languages**, keyboard navigation, controls labeled for screen readers, light and dark themes, and Windows high contrast support. Press **Ctrl+F** to find a setting by name.

</details>

</details>

## FAQ

<details>
<summary>Questions and answers</summary>

**Missing thumbnails?** Open **SageThumbs 2K → Repair & updates → Run Doctor**. For one missing thumbnail, choose **Check a file…**. Read the **Verdict** before changing anything. [Check a single file or run Doctor from PowerShell](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#how-to-run-doctor).

<details>
<summary><b>What do I need to install?</b></summary>

Use Windows 11 on x64 or ARM64. The regular installer registers the shell components. Choose the portable zip if you need per-user setup. To check the installer’s publisher, open **Properties → Digital Signatures** and look for **LUNARWERX LLC**.

</details>

<details>
<summary><b>Why do I still see an icon for a supported file?</b></summary>

Try **Large icons**, then check that thumbnails are enabled in **General** and the extension is selected in **File types**. Check the maximum file size, too. A cloud-only file may need a local copy. If Doctor finds a registration problem, use **Repair file associations**.

[More thumbnail fixes](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#thumbnails)

</details>

<details>
<summary><b>Is the Explorer preview pane the same as pressing Space?</b></summary>

The Explorer pane sits beside your files. Toggle it with **Alt+P** on an installed copy. It’s free for personal use. **Space** opens Quick preview in a separate window with browsing, playback and photo review. You can try it for 14 days.

</details>

<details>
<summary><b>Can I switch a personal installation to business use?</b></summary>

Open **Settings → Licence** and choose **Start 7-day business trial** or enter your business key. [Licensing FAQ](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#licensing)

</details>

[Full FAQ](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md) · [Installer warnings](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#antivirus-and-smartscreen) · [Updates and uninstalling](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/docs/FAQ.md#settings-updates-uninstalling)

</details>

## 📜 License

Free for noncommercial use. Business use requires a subscription per Windows installation.

<a id="plans-and-free-trials"></a>
<details open>
<summary><b>Personal, Supporter and Business terms</b></summary>

- **Personal** includes free thumbnails, the Explorer preview pane and right-click tools such as Convert and Resize for personal and non-commercial use.
- **Supporter** costs **US$2 a month or US$20 a year** for home use. Quick preview, screenshots, OCR, settings sync and AI assistant tools each have a 14-day trial.
- **Business** requires an active subscription for commercial use per Windows installation. It includes all Supporter features and priority support. Subscribe for [US$5 a month](https://go.lunarwerx.com/sagethumbs/buy/monthly) or [US$50 a year](https://go.lunarwerx.com/sagethumbs/buy). Enter your key in **Settings → Licence**.

[Manage subscription](https://go.lunarwerx.com/sagethumbs/manage) · [Request a quote](https://github.com/LunarWerxs/SageThumbs-2k/issues/new?template=licence_quote.yml) · [Terms of Service](https://go.lunarwerx.com/sagethumbs/terms)

</details>

<details>
<summary>SageThumbs 2K License</summary>

[Full text and required notices](https://github.com/LunarWerxs/SageThumbs-2k/blob/main/.github/LICENSE.md)

</details>

## ⭐ Like it? Help it grow

If SageThumbs 2K earned a spot on your new PC, [star the repo](https://github.com/LunarWerxs/SageThumbs-2k), [leave a review on SourceForge](https://sourceforge.net/projects/sagethumbs-2k/) or [recommend it on AlternativeTo](https://alternativeto.net/software/sagethumbs-2k/about/).

Found a file that won’t preview? [Open an issue](https://github.com/LunarWerxs/SageThumbs-2k/issues) with the file type, Windows version and what you expected to see. You can also use **About → Send feedback** or [join Discord](https://lunarwerx.com/discord).

## 🙏 Credits

<details>
<summary>Who and what it builds on</summary>

Thanks to Nikolay Raspopov for the original [SageThumbs](https://github.com/raspopov/SageThumbs). The new implementation builds on [image-rs](https://github.com/image-rs/image), [resvg](https://github.com/linebender/resvg), [windows-rs](https://github.com/microsoft/windows-rs), [djvu-rs](https://crates.io/crates/djvu-rs) and [ImageMagick](https://imagemagick.org/).

[DarkThumbs](https://github.com/fire-eggs/DarkThumbs) and [Calibre](https://calibre-ebook.com/) inspired the ebook and comic covers, [Flameshot](https://flameshot.org/) inspired the capture editor and [XnShell](https://www.xnview.com/) inspired the right-click tools.

<div align="center">

Made by [LunarWerx Studios](https://lunarwerx.com) · [RepoYeti](https://repoyeti.com) · [QuickDictate](https://quickdictate.lunarwerx.com) · [WatchArr](https://watcharr.lunarwerx.com)

<sub>Made with 🦀 for people who have too many weird files.</sub>

</div>

</details>

## What SageThumbs 2K is

<details>
<summary>The longer description</summary>

SageThumbs 2K is a thumbnail handler and preview tool for Windows File Explorer, written in Rust as a new version of the idea behind the original SageThumbs. It adds Explorer thumbnails for formats Windows does not show, such as PSD, HEIC, AVIF, camera RAW, CBZ and CBR comics, EPUB, CAD and 3D files, and it has a command line and an MCP server. It runs on 64-bit Intel, AMD and Arm PCs. It is made by [LunarWerx Studios](https://lunarwerx.com), an independent software studio.

</details>

## ⭐ Star history

<a href="https://www.star-history.com/?repos=lunarwerxs%2Fsagethumbs-2k&type=date&legend=bottom-right"><img src="https://api.star-history.com/svg?repos=lunarwerxs%2Fsagethumbs-2k&type=Date&theme=dark&legend=bottom-right" width="100%" alt="SageThumbs 2K GitHub stars over time"></a>
