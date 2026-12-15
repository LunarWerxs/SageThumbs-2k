# SageThumbs 2K FAQ

Short answers to the things people actually ask. If your problem is thumbnails not appearing,
start with **`st2k doctor`** (below): it checks the whole chain and prints a fix for each thing
it finds, which is faster than guessing.

- [Thumbnails](#thumbnails)
- [Press Space to preview](#press-space-to-preview)
- [Right-click menu](#right-click-menu)
- [Antivirus and SmartScreen](#antivirus-and-smartscreen)
- [Portable version](#portable-version)
- [Settings, updates, uninstalling](#settings-updates-uninstalling)
- [Formats](#formats)
- [Licensing](#licensing)

---

## Thumbnails

<details>
<summary><b>Thumbnails are not showing up at all</b></summary>

Run this in a terminal and read what it says:

```
st2k doctor
```

It is read-only, it walks the entire chain (Windows' own thumbnail switches, our four
registrations, whether the DLL actually loads, whether another program has taken over the file
types, your settings, and a live decode test), and it prints a specific fix under anything that
is wrong. When asking for help, use its zip export, which bundles its findings with the relevant tail of
the error log, instead of pasting output by hand. You will get a much faster answer.

The three most common causes it finds:

1. **Windows is set to "Always show icons, never thumbnails".** File Explorer, View, Options,
   View tab, untick it. A group policy can also force this on managed machines.
2. **Another program took the file types.** Photo tools often claim `.jpg`, `.png` and RAW on
   install. Fix it in Settings, Repair & updates, **Repair file associations**, which re-registers every
   format you have enabled and then clears the thumbnail cache. If a program keeps winning
   anyway, tick **Take control from other apps** just below that button (off by default): it
   puts SageThumbs 2K's thumbnail and preview handler ahead of theirs for every enabled type, for
   your account only, and unticking it hands each one back.
3. **Your antivirus quarantined the DLL during setup.** See
   [Antivirus and SmartScreen](#antivirus-and-smartscreen).

</details>

<details>
<summary><b>The portable copy showed thumbnails, the installed one did not</b></summary>

The installer registers SageThumbs 2K for the whole PC, and Windows reads a thumbnailer registered
for your account alone ahead of that. Two things put one there: another program that installed
for your account only, and an earlier portable copy that was deleted without being switched off
first. The portable copy registers for your account itself, which is why it worked.

Since 5.5.0, setup and Settings clear a leftover portable registration and take those file types
back, remembering what was there. The next time Settings opens, it asks once whether to keep it
that way; No hands them back to the other program, and Settings, Repair & updates, **Repair
file associations** takes them again later. `st2k doctor` lists both under "Per-user overrides".

</details>

<details>
<summary><b>Why does the old right-click menu still appear after an update?</b></summary>

File Explorer can keep the previous menu in memory. If the desktop or taskbar has it loaded,
the new menu appears the next time you sign in to Windows. You can keep working until then.

For folders running separately, setup may offer **Reopen folders**. Let file copies and moves
finish first. SageThumbs tries to restore the folders, but tab groups may change.
Choose **Later** to leave them open. Silent updates leave all Explorer windows alone.

</details>

<details>
<summary><b>Some thumbnails appear, others stay as blank icons</b></summary>

Windows caches thumbnails aggressively, and a file it failed on once stays failed. Settings,
Advanced, **Rebuild thumbnail cache** clears Windows' cache and restarts Explorer, then reopens
the folder windows you had open.

If it is a whole format rather than scattered files, check that format is ticked in Settings,
File types.

If it is one particular video, run `st2k doctor <that file>` and read the **Video codec** line.
Video frames decode through the codecs Windows ships, and two things stop that: a codec Windows
does not have, or an H.264 file in a profile the Windows decoder does not implement at all.
HEVC (H.265: iPhone `.mov`, most phone `.mp4`, and `.ts` / `.m2ts` / `.mts` recordings) is an
exception to the first: when Windows lacks the paid "HEVC Video Extensions", the Full install
decodes a keyframe through the HEVC decoder inside its bundled ImageMagick instead, slower but
with no add-on, 4:2:2, 4:4:4, monochrome and interlaced recordings included, and HEIC photos
and HEIF image sequences (`.heics`) take the same route. Only the Compact install, which has no
ImageMagick, still needs the Store extension for them. AV1 (`.mp4`, `.mkv`, `.webm`) is the
other exception: without the free "AV1 Video Extension", SageThumbs decodes a keyframe with its
own AV1 decoder, the one it uses for `.avif` pictures. The preview still needs the Store
extension to play either kind of video. Dolby Vision HEVC takes the same route: profile 8
files decode as the HDR10 picture underneath, and profile 5 files (whose picture comes out
green on anything that ignores Dolby Vision) get their colours from the Dolby Vision data in
the frame, which SageThumbs applies itself. Dolby Vision is Dolby's patented format; whether
that part ships is the owner's decision. 10-bit H.264 ("Hi10p",
the usual format of anime encodes) is one of those, and SageThumbs decodes it itself, in `.mkv`,
`.mp4` and `.ts` / `.m2ts` / `.mts` files alike. 4:4:4 and
4:2:2 colour, which some encoders write when asked for `yuv444p` or similar, are skipped on
purpose and instantly, because the Windows 10 decoder hangs on such files rather than declining
them. Re-encode those as ordinary 8-bit 4:2:0 H.264 (`ffmpeg -c:v libx264 -pix_fmt yuv420p`),
or attach cover art, which is shown whenever no frame can be decoded.

MPEG files need nothing installed. Windows has no decoder path at all for MPEG-1 system
streams (VideoCD-era `.mpg`, and what most late-1990s cameras recorded) or for bare MPEG video
streams (`.m1v`, `.m2v`), and it opens DVD-style `.vob` files and recordings (`.ts`, `.m2ts`,
`.mts`, or a broadcast capture named `.mpg`) only with the Store's **MPEG-2 Video Extension**;
SageThumbs 2K draws all of those itself whenever Windows declines, so that extension is
optional (with it installed, Windows draws those frames a little faster). Two cases still
want it: MPEG-2 video inside a Matroska file, and an interlaced recording that stores each
frame as two half-pictures, where the frame comes from Windows' own decoder.

</details>

<details>
<summary><b>My PNG, GIF or BMP thumbnails look different since I installed it, on the desktop too</b></summary>

That is SageThumbs 2K drawing them. It registers for the picture formats Windows can already
show (PNG, GIF, BMP, TIFF, WebP and more), not only the ones Windows cannot, and the desktop is
just another Explorer view, so its thumbnails follow the same rules as every folder. JPEG is
usually still drawn by Windows, which keeps its own JPEG thumbnailer pinned to that file type.

A small picture sits at its real size in the middle of the tile, exactly as Windows shows it.
Versions before 3.0.5 enlarged it to fill the tile, which is the difference most people
noticed. Colours can shift a little on a file that carries a colour profile, because SageThumbs
honours the profile.

To hand a format back to Windows: Settings, File types, untick it, then Settings, Repair &
updates, **Rebuild thumbnail cache**. Windows draws that format again from the next browse, on the
desktop included.

</details>

<details>
<summary><b>Some JPEGs show no format mark in Large icons, but do in Extra large icons</b></summary>

Those JPEGs carry a small copy of the photo inside the file (an EXIF thumbnail, usually about
160 pixels across). When that copy has the same shape as the photo, Windows draws Large icons and
smaller straight from it, before it asks any thumbnail program, SageThumbs included. So those
tiles have no format mark or checkerboard, and they look a little soft because the small copy is
scaled up. Extra large icons needs a bigger picture than the copy, so Windows asks SageThumbs and
the mark appears. A JPEG without such a copy, or whose copy has a different shape (common with
cameras that store a 4:3 copy of a 3:2 photo), gets the mark at every size.

This is how Windows' thumbnail cache works: no SageThumbs setting changes it, and rebuilding the
thumbnail cache does not either. To check one file, run
`st2k doctor "<the file>"`: its **Embedded thumbnail** line says when Windows draws the file
itself, how big the stored copy is, and which icon views it affects.

</details>

<details>
<summary><b>A video I rotated plays upright everywhere but shows sideways in the thumbnail</b></summary>

That's fixed. Some editors write a rotation flag instead of re-encoding the pixels (for example
`ffmpeg -display_rotation 90 -i in.mp4 -c copy out.mp4`), which is instant and keeps full
quality. Windows and practically every player honour that flag; older SageThumbs versions did
not, so the thumbnail matched the original orientation instead of the rotated one. It now reads
the flag and turns the picture to match, for both the MP4 family (`.mp4`, `.mov`, `.m4v`,
`.3gp`) and Matroska (`.mkv`, `.webm`). If you still see a sideways thumbnail, run `st2k doctor`
to check your version.

</details>

<details>
<summary><b>Photoshop thumbnails look soft or undersized in the large preview pane</b></summary>

A `.psd` or `.psb` carries a small built-in thumbnail, usually about 160 pixels regardless of the
artwork's real size. Explorer's large preview pane and Quick preview ask for something closer to
2048 pixels, and older versions answered that request with the same small built-in thumbnail, so
the picture never got sharper no matter how long you waited. It now renders the full-resolution
artwork whenever the built-in thumbnail is too small for what was asked. Ordinary icon views are
unchanged and just as fast, since the built-in thumbnail really is big enough there. The Space-bar
Quick preview is fixed the same way, including for PSD/PSB files over about 256 MB, which
previously stayed stuck on the small thumbnail with nothing in the log to explain why.

</details>

<details>
<summary><b>Thumbnails work in a folder, but the file is blank in OneDrive or Synology Drive</b></summary>

Inside a synced cloud folder, Windows asks only the cloud app for thumbnails, even for files
that are fully downloaded. SageThumbs links itself into that slot (Settings > General >
**Thumbnails in OneDrive & cloud folders**, on by default) so downloaded files get the same
thumbnails as anywhere else, and hands everything else back to the cloud app.

If the file is online-only, there are no bytes on the disk to read. Windows will not download a
file just to draw a thumbnail, and neither will we. Mark the folder **Always keep on this
device** and the thumbnails appear.

If a cloud folder still shows plain icons, `st2k doctor` lists every cloud folder and whether
SageThumbs is linked into it; opening Settings re-links one the cloud app took back.

</details>

<details>
<summary><b>A file shows a thumbnail in Explorer but a plain caption in the right-click menu</b></summary>

That is deliberate, not a bug. The little preview tile inside the right-click menu is drawn
**inside `explorer.exe` itself**, so it only runs the cheap, safe decoders. Video frames, PDF
pages and anything that needs the bundled ImageMagick are skipped there and show the file name
and size instead. Those same files still thumbnail normally in the folder and in the preview
pane, which run in their own isolated process where a slow or hostile file cannot hurt Explorer.

---

</details>

## Press Space to preview

<details>
<summary><b>Nothing happens when I press Space</b></summary>

It may be switched off. It starts **on**, unless another Space-bar previewer (QuickLook,
Seer) was already installed, because two of them fight over every press of Space. Turn it on
in Settings, Quick preview. It runs a small background helper, the same one the hotkeys use.
Choosing **No thanks** when asked about the free trial switches it off too, and Space goes back
to Windows; switch it on again to be asked again.

</details>

<details>
<summary><b>It works in Explorer but not in Everything</b></summary>

**Click a result first.** While your cursor is still in Everything's search box, Space types a
space, which is what it should do. The preview is only ever offered to the result list.

Both **Everything 1.4 and 1.5** work, installed or portable, under any instance name. If Space
still does nothing after you have clicked a result, check the next question. An Everything
running as administrator is by far the most common cause, and it looks exactly like this.

</details>

<details>
<summary><b>It does not work when Everything runs as administrator</b></summary>

**Space cannot work there, but a hotkey can.** Windows deliberately stops a normal program from
seeing keys typed into a program running as administrator. Our background helper is a normal
program, so when an administrator window is in front the keypress never reaches us. Nothing about
your settings is wrong; the keystroke simply never arrives.

A **global hotkey is different**. Windows matches the combination itself and hands it to us
directly, and that still happens over an administrator window. Reading which file you have
selected works there too. So the preview itself is fine, it is only the Space key that is lost.

**The fix, if you want to keep running as administrator:** open Settings, Quick action, and bind a
hotkey to **"Quick preview the selected file"**. That key then previews the selected file
anywhere, including in an administrator window, exactly as Space does elsewhere.

**Your hotkey must include Ctrl, Alt or Shift.** That is a Windows rule, not ours: a plain
single-key shortcut is delivered like ordinary typing and gets blocked over an administrator
window in exactly the same way Space does, while a combination is handled by Windows itself and
comes through. **Ctrl+Space** is the natural pick if you want it to feel like Space.

**The other fix** is to stop running as administrator, which also brings Space back:

SageThumbs tells you this by itself, too. When an administrator window it would have served
becomes active, a tray notification explains that Space cannot work there and what to do instead.
**Click the notification** and it opens Settings so you can bind the hotkey there and then. It
repeats on a widening interval while the situation lasts, so it never silently gives up on you.

If you missed it, or you have hidden the tray icon, **run `st2k doctor` with the window open**:

```
[FAIL] Running as administrator    Everything is running as administrator, so Windows
                                   never delivers the Space keypress to us
```

The supported way around it is a "UI Access" build, a specially marked program Windows lets
reach administrator windows, and SageThumbs does not ship one. **The fix is to run Everything
as a standard user**, which voidtools also recommends:

- In Everything: Tools, Options, General, untick **Run as administrator**, tick **Everything
  Service**, then exit and restart Everything.
- Make sure the title bar does not say `[Administrator]`.

The same limitation applies anywhere else: if the window in front is running as administrator,
Space will not preview.

</details>

<details>
<summary><b>It does not work in an app's Open/Save dialog</b></summary>

Two things to check:

1. **Click a file in the list first.** When the dialog opens, the cursor is in the file-name
   box, and Space has to keep typing a space there.
2. **The app has to be 64-bit.** Old 32-bit programs are not supported, and there is no plan to
   add them.

</details>

<details>
<summary><b>Space also toggles the file's selection</b></summary>

Yes. We never swallow the key, so Explorer still receives it, which is what stops keys getting
stuck and keeps antivirus software happy. Every previewer that works this way has the same
overlap.

---

</details>

## Right-click menu

<details>
<summary><b>The menu is missing, or only the small Windows 11 menu appears</b></summary>

Windows 11 shows a short menu first, with **Show more options** at the bottom for the classic
one. SageThumbs appears in both, but the preview tile only exists on the classic menu, because
the Windows 11 menu cannot draw custom images at all.

</details>

<details>
<summary><b>I want fewer entries, or a different order</b></summary>

Settings, Right-click menu, **Edit menu items**. You can untick anything and drag entries and
their dividers into whatever order you want. The menu mirrors your list exactly.

---

</details>

## Antivirus and SmartScreen

<details>
<summary><b>Windows says "Windows protected your PC"</b></summary>

That is SmartScreen reacting to a new installer that has not built up a download reputation.
Every release since 3.0.0 is code-signed by LUNARWERX LLC (right-click the file, Properties,
Digital Signatures), which is what makes the screen rarer and shorter-lived; a brand-new release
can still meet it for its first days. If you got the file from our GitHub releases page, click
**More info**, then **Run anyway**.

</details>

<details>
<summary><b>My antivirus flagged it</b></summary>

It happens, and it is a false positive. Two honest reasons it is more likely for this program
than for most:

- It is a shell extension, so it loads into `explorer.exe`. That is normal for a thumbnail
  program and unusual for everything else.
- The Open/Save dialog preview works by briefly loading a small helper into the program that
  opened the dialog. There is no other way to read a file dialog's selection, and it is the same
  technique other preview tools use, but it does look unusual to a scanner.

Scanners that judge what a program *does* (Kaspersky's among them) are a separate case. Since
3.7.1 setup avoids the steps they watch for: it no longer writes itself into the Windows Run
list, creates its scheduled tasks through `schtasks.exe`, or ends Explorer to restart it.

If a scanner quarantines the DLL, thumbnails stop working and setup will tell you so. Allow the
install folder, then run Settings, Repair & updates, **Repair file associations**. Reports of specific
scanners flagging a release are welcome; we submit them.

---

</details>

## Portable version

<details>
<summary><b>What does the portable zip actually do?</b></summary>

Thumbnails and the classic right-click menu work, with no installer and no administrator rights.
Everything that is a normal program works too: Settings, Convert and Resize, Quick preview,
screenshots, OCR, the eyedropper, the folder tools and the command-line tool.

</details>

<details>
<summary><b>What does it not do?</b></summary>

Three things need registrations only an installer can make: the Explorer **preview pane**, the
**Details pane** columns, and the **Windows 11 modern menu**.

</details>

<details>
<summary><b>I moved the folder and thumbnails stopped</b></summary>

The registration records the exact path of the DLL, so moving the folder breaks it. Unregister
before you move it, then register again in the new location (Settings, General).

---

</details>

## Settings, updates, uninstalling

<details>
<summary><b>Where are my settings stored?</b></summary>

Normally in the registry, under `HKCU\Software\SageThumbs2K`. The portable copy instead keeps
everything in a `SageThumbs2K.ini` next to the program, so unzipping it somewhere else leaves no
trace behind.

</details>

<details>
<summary><b>How do I uninstall?</b></summary>

Normal Windows uninstall (Settings, Apps). It removes the registrations too. Windows keeps the
thumbnails it cached while SageThumbs was installed; the uninstaller asks whether to clear that
cache at the next restart (unticked keeps everything, and Windows' Disk Cleanup can clear it any
time later). Unattended uninstalls leave it alone unless the command carries `/RESETTHUMBCACHE`.
For the portable copy, unregister first (Settings, General), then delete the folder.

---

</details>

## Formats

<details>
<summary><b>Which formats are supported?</b></summary>

Run `st2k formats` for the live list and the per-category breakdown. It is 300+ across images,
camera RAW, ebooks and comics, documents, audio and video.

</details>

<details>
<summary><b>Can you add format X?</b></summary>

Ask. Use **Send feedback** in the About box, or open a GitHub issue. What decides it is whether
the format can be read without a huge dependency: many "project" formats have a preview image
baked inside that we can pull out cheaply, and those are easy wins.

</details>

<details>
<summary><b>Why did some large Photoshop files not convert?</b></summary>

Older versions quietly skipped any PSD or PSB over about 270 MB when converting, with no error
and no mention in the summary beyond a smaller "converted N of M" count. That was a leftover
safety limit meant for files Explorer draws thumbnails of automatically, not files you picked
and asked to convert. It's fixed: a file you choose to convert now gets a limit sized for the
job, well past the 2 GB ceiling the .psd format has. The "Max file size (MB)" setting was never
related to this, so changing it would not have helped.

</details>

<details>
<summary><b>Why is the download this size?</b></summary>

Most of it is a trimmed copy of ImageMagick, which covers the long tail of unusual formats. The
Compact installer leaves it out and is much smaller; everything with a native decoder still
works.

---

</details>

## Licensing

<details>
<summary><b>Does anything become paid after 14 days?</b></summary>

Thumbnails, Explorer's preview pane, the right-click menu and the `st2k` command line are free
for home use and stay free. **Supporter** (US$2 a month or US$20 a year) adds Quick preview,
the screenshot tool, OCR, settings sync and the tools for AI assistants. Each of those has its
own free 14-day trial, and a trial starts only when you choose **Start free trial**: the first
time you reach for one, SageThumbs 2K asks. **No thanks** starts nothing; for Quick preview
and the screenshot tool it also gives Space or the capture key back to Windows. Three days
before a trial ends, a notice says so. When it ends, that feature asks for Supporter, and
everything free stays as it was. OCR on the command line, settings sync and the AI assistant
tools start their trials from **Settings ▸ Licence ▸ Start a free trial…**. No card, no
sign-up, nothing to cancel. One exception: a copy with a licence on record that can't reach the
licence server right now is not asked; the feature keeps working on its trial until the licence
is confirmed, so a paid copy that is offline is never offered a trial it does not need.

</details>

<details>
<summary><b>Can I use this at work?</b></summary>

The licence is PolyForm Noncommercial 1.0.0. It is free for personal use, and commercial use
needs a commercial licence per Windows installation ([Terms of Service](https://terms.connections.icu/public/terms/sagethumbs-2k)). It is a subscription: US$5 a month or US$50 a year, per installation. It covers that installation for as long as the subscription is paid. Paying for one month covers one month; it does not buy a permanent licence. When it ends, that installation is no longer licensed for commercial use, and SageThumbs 2K asks for a key again. To start the free 7-day business trial, choose Business when the installer asks, or, on a copy installed as Personal, press **Start 7-day business trial** under **Settings ▸ Licence** at any time (Windows asks for an administrator to confirm). Going back to Personal needs a reinstall. A business licence includes commercial (work) use, every Supporter feature, priority support, and every paid feature added later. Subscribe monthly at
<https://go.lunarwerx.com/sagethumbs/buy/monthly> or yearly at
<https://go.lunarwerx.com/sagethumbs/buy> (card via Stripe); manage or cancel at
<https://go.lunarwerx.com/sagethumbs/manage>, signing in with the email you paid with. One seat key per
installation is emailed to the address you used at checkout, usually within a few minutes
(the checkout page calls it a "redemption code": same thing, it starts with `esk_`). Check your
spam or junk folder; if it has not arrived, tell us through **Send feedback** in the app's About box.
Redeem it yourself, see below. For volume or site licences, purchase orders or bank transfer,
[request a quote](https://github.com/LunarWerxs/SageThumbs-2k/issues/new?template=licence_quote.yml).

</details>

<details>
<summary><b>How does a business licence work?</b></summary>

It comes as a seat key (`esk_...`), redeemed under **Settings ▸ Licence**. The installer asks
up front whether a copy is for personal or business use. A copy installed as Personal can
switch to Business at any time: **Settings ▸ Licence ▸ Start 7-day business trial** (Windows
asks for an administrator to confirm). Going back to Personal still needs a reinstall, there's
no toggle for it in Settings. A portable copy has no installer to ask, and counts as business
use as soon as a key is redeemed on it. To start the free business trial, choose Business when
the installer asks, or use that button: the copy starts a **7-day trial** with every
feature working and no key, account or card; a strip across the Settings window shows the
days left, with buttons to enter a key or buy one. When the 7 days are up it asks for a key for
**3 more days**, and after that thumbnails, previews, the Details pane and the right-click menu
stop on that computer until a key is entered (`st2k doctor` says so in plain words). Entering a
key at any point puts everything back at once. Once a key is redeemed, the licence check runs
quietly in the background and tolerates about a week offline before the reminders start again;
a copy that once held a key is never stopped by a network outage. Choosing Personal on a
computer that was set up for business use asks once whether you are sure.

</details>
