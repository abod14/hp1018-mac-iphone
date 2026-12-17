# طابعة HP LaserJet 1018 على الماك والآيفون والآيباد

[English below](#english)

حزمة تشغّل طابعة HP LaserJet 1018 القديمة على أجهزة الماك بمعالجات Apple، وتتيح الطباعة من الآيفون والآيباد عبر الواي فاي.

## ⬇️ [تحميل المثبّت](https://github.com/abod14/hp1018-mac-iphone/releases/latest/download/HP-LaserJet-1018.pkg)

## المتطلبات

- ماك بمعالج Apple (M1 أو أحدث)، وmacOS 13 أو أحدث. جُرّب على macOS 27 فقط.
- طابعة موصولة بالماك عبر USB.
- حساب مدير على الماك، واتصال بالإنترنت أثناء التثبيت.

## التثبيت

1. صِل الطابعة وشغّلها. إذا أضافها الماك تلقائيًا فاحذفها من «الطابعات والماسحات الضوئية».
2. افتح ملف `HP-LaserJet-1018.pkg` الذي نزّلته.
3. سيمنع الماك فتحه أول مرة، لأن المثبّت غير موقّع لدى Apple. أغلق الرسالة **دون نقله إلى سلة المهملات**، ثم افتح **إعدادات النظام ← الخصوصية والأمن**، وانزل إلى الأسفل، واضغط **فتح على أي حال**.
4. اتبع الخطوات. إذا أردت الطباعة من الآيفون والآيباد، فحدّد خيارها في خطوة «نوع التثبيت».
5. انتظر دقيقة، ثم اطبع واختر **HP LaserJet 1018**.

**تنبيه:** خيار الآيفون والآيباد يسمح لأي جهاز على شبكتك بالطباعة دون كلمة مرور. لا تستخدمه على شبكة عامة.

## الطباعة من الآيفون والآيباد

اتصل بشبكة الواي فاي نفسها، ثم: مشاركة ← طباعة ← **HP LaserJet 1018 iPad**. يجب أن يكون الماك مفتوحًا وغير نائم.

## إذا لم تطبع

- افصل كهرباء الطابعة 15 ثانية، ثم شغّلها وانتظر نصف دقيقة.
- صِلها بالماك مباشرة بدل الموزّع (Hub).
- السجل: `/Library/Logs/HP1020/hp1020-fwd.log`

## الإزالة

افتح Terminal واكتب أحد الأمرين:

```sh
sudo sh /Library/Printers/HP1020/share/phone-sharing/disable.sh   # إيقاف المشاركة مع الجوالات فقط
sudo sh /Library/Printers/HP1020/share/uninstall.sh               # إزالة كل شيء
```

إيقاف المشاركة يوقف مشاركة الطابعات في الماك كله.

---

## English

Runs the HP LaserJet 1018 on Apple silicon Macs and lets iPhones and iPads print to it over Wi-Fi, through the Mac.

**[Download the installer](https://github.com/abod14/hp1018-mac-iphone/releases/latest/download/HP-LaserJet-1018.pkg)** (Apple silicon, macOS 13 or later; tested on macOS 27 only)

1. Connect the printer by USB and switch it on. If macOS added it by itself, remove it in Printers & Scanners first.
2. Open `HP-LaserJet-1018.pkg`. It is not signed with Apple, so macOS blocks it the first time: close the message without moving the file to the Trash, then go to System Settings > Privacy & Security and click **Open Anyway**.
3. Follow the steps. Tick the iPhone and iPad option if you want it. You need to be online.

The iPhone and iPad option lets any device on your local network print without a password. Do not use it on a public network. The Mac must be awake to print from a phone.

Remove with `sudo sh /Library/Printers/HP1020/share/uninstall.sh`. To stop phone printing only: `sudo sh /Library/Printers/HP1020/share/phone-sharing/disable.sh`. Stopping phone printing turns off printer sharing for the whole Mac.

### From source

With the Command Line Tools installed, build the installer with `sh ./installer/build-pkg.sh HP-LaserJet-1018.pkg`, or install without it using `sudo sh ./install.sh` (add `--phones` for iPhone and iPad).

## Status

- Tested with one HP LaserJet 1018 on macOS 27.2.1 (Apple silicon), printing from the Mac and from an iPhone.
- The installer (version 1.1) has been run on that same Mac only, over an earlier install. It set up the printer and phone printing by itself. It has not been tried on a Mac that never had the driver.
- `uninstall.sh` has not been run end to end.
- The LaserJet 1020 has not been tested with this package.
- Fixed here: with the original driver, the first job after power-on printed and the next one hung until a power cycle. This package switches off the printer's background status reports. After the change, three jobs in a row finished without a restart, one of them after seven idle minutes. This was tested on one printer only.
- Fixed here: after switching the printer off and on within two minutes, the firmware was not sent again and pages vanished without printing.
- macOS warns that printer drivers of this kind will stop working in a future CUPS version.

## Credits and license

- `driver/` is a copy of `hp1020-macos` with changes in `src/foo2zjs/foo2zjs.c`, `scripts/hp1020-fwd` and `scripts/hp1020-common.sh` (marked 2026-12-17), from [joredos/hp1018](https://github.com/joredos/hp1018), which did the main work of this package.
- It includes **foo2zjs**, **zjsdecode** and **arm2hpdl** by Rick Richardson, and **JBIG-KIT** by Markus Kuhn.
- `installer/`, `phone-sharing/`, the top-level scripts and this README were added in December 2026 and written with Claude (Anthropic).

License: GPL-2.0-or-later, without any warranty. See [LICENSE](LICENSE).

The printer firmware is © HP. It is **not included** here; the installer downloads it from a [foo2zjs mirror](https://github.com/koenkooi/foo2zjs) and checks its checksum. HP and LaserJet are trademarks of HP Inc. This project is not affiliated with or endorsed by HP or Apple.
