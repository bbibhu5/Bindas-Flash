<div align="center">

<h1>⚡ Bindas Flash</h1>

<p>
  <b>Material 3 Expressive (Android 16–17) Phone-to-Phone USB OTG Fastboot Flasher, Native Payload Dumper &amp; <code>flash_all.bat</code> / <code>flash_all.sh</code> Script Runner</b>
</p>

<p>
  Maintained by <b>Bindas B</b> (<a href="https://github.com/bbibhu5">@bbibhu5</a>) · Forked from <b>Leaf Flasher</b> by <b>sid_imp</b> (<a href="https://github.com/devvsid/LeafFlasher">@devvsid</a>)
</p>

<p>
  <a href="https://github.com/bbibhu5/Bindas-Flash/releases/latest">
    <img src="https://img.shields.io/github/v/release/bbibhu5/Bindas-Flash?style=for-the-badge&label=Download%20APK&logo=android&logoColor=white&color=8B5CF6" alt="Latest Release" />
  </a>
  <a href="https://github.com/bbibhu5/Bindas-Flash/actions/workflows/build-and-release.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/bbibhu5/Bindas-Flash/build-and-release.yml?style=for-the-badge&label=CI%20Build&logo=githubactions&logoColor=white&color=4F8CFF" alt="Build Status" />
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-Apache--2.0-EC4899?style=for-the-badge&logo=open-source-initiative&logoColor=white" alt="Apache-2.0 License" />
  </a>
</p>

<p>
  <a href="#-download--install">Download</a> •
  <a href="#-whats-new-in-bindas-flash">What's New</a> •
  <a href="#-core-features">Features</a> •
  <a href="#-requirements">Requirements</a> •
  <a href="#-credits--attribution">Credits</a> •
  <a href="#-license">License</a>
</p>

</div>

---

## 📥 Download & Install

Grab the latest signed APK directly from the [GitHub Releases](https://github.com/bbibhu5/Bindas-Flash/releases/latest) page and install it on your host Android device (Android 7.0 / API 24 or higher).

---

## ✨ What's New in Bindas Flash

* **Material 3 Expressive UI (Android 16–17 Aesthetic):** Reimagined with pill-shaped containers, extra-rounded `28dp` squircle cards, zero-border glassmorphic surfaces, soft ambient elevation shadows, vibrant **blue → purple → pink** gradient accents, and a floating gradient navigation dock.
* **Native Payload Dumper (`payload.bin` & OTA `.zip`):** Inspect and selectively extract individual partitions (`boot`, `init_boot`, `vendor_boot`, `dtbo`, `vbmeta`, `super`, etc.) directly from standalone `payload.bin` files or multi-GB OTA `.zip` packages without unpacking the full archive—ideal for Magisk, KernelSU, and APatch workflows.
* **Smart `flash_all.bat` & `flash_all.sh` Script Runner:**
  * Parses Windows `.bat` / `.cmd` and Linux / Shell `.sh` fastboot ROM scripts, stripping boilerplate (`@echo`, `pause`, `if`, `%*`, `$@`, redirections, and path prefixes).
  * **Bootloader-Lock Safety Priority:** Automatically prioritizes `flash_all.sh` / `flash_all.bat` and dirty-flash scripts (`flash_all_except_storage.*`) over bootloader-locking scripts (`flash_all_lock.bat`) when scanning ROM folders or ZIPs.
  * Supports Clean Flash / Dirty Flash wipe toggles, A/B slot targeting, AVB `vbmeta` `--disable-verity` / `--disable-verification` patching, and post-flash reboot targets.
* **Phone-to-Phone USB OTG Engine:** Full Fastboot, FastbootD, Recovery ADB Sideload, Single Partition Flashing, ADB File Explorer, and live device log grabbing—no PC required.

---

## 📱 Core Features

| Module | Capabilities |
| :--- | :--- |
| **ROM Script Flasher** | Load ROM `.zip` archives, extracted folders, or individual `.img` + `flash_all.bat` / `flash_all.sh` scripts with step-by-step queue execution, pause/resume, and wipe controls. |
| **Payload Dumper & Partitions** | Zero-copy inspection and multi-partition extraction from `payload.bin` and OTA `.zip` files, plus direct single-partition flashing with live transfer speed. |
| **ADB Sideload** | Sideload recovery `.zip` packages over USB OTG directly to custom or stock recoveries with real-time progress metrics. |
| **Files & Device Controls** | Browse and transfer files in Recovery/ADB mode, switch active A/B slots (`a`/`b`), grab device logs, and reboot to System, Bootloader, FastbootD, or Recovery. |

---

## 🔌 Requirements

* **Host Phone:** Android 7.0+ with USB OTG support enabled.
* **Cable:** A reliable USB-C to USB-C data cable or USB OTG adapter + data cable.
* **Target Phone:** Unlocked bootloader (for Fastboot / FastbootD flashing) or Recovery ADB Sideload mode (for sideloading `.zip` packages).

---

## 🙏 Credits & Attribution

**Bindas Flash** is a customized fork built on top of **[Leaf Flasher](https://github.com/devvsid/LeafFlasher)** by **[sid_imp (@devvsid)](https://github.com/devvsid)**.

Full credit and appreciation go to **sid_imp** and the Leaf Flasher community for creating the original USB OTG Fastboot / FastbootD / ADB Sideload engine, `PayloadDumper`, `FlashScriptParser`, `RomZipExtractor`, and Android architecture that power this app.

* **Upstream Project:** [Leaf Flasher by sid_imp](https://github.com/devvsid/LeafFlasher) (Apache License 2.0)
* **Additional Open-Source Attributions:** See [`NOTICE`](NOTICE) for complete acknowledgments, including `otaripper` (Apache-2.0), AOSP Platform Tools (Apache-2.0), Apache Commons Compress, Tukaani XZ, Zstd-jni, Jetpack Compose, and the Nunito font family.

---

## 📄 License

Licensed under the **Apache License, Version 2.0**. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE) for full terms.
