# طابعة HP LaserJet 1018 على الماك والآيفون والآيباد

[English below](#english)

حزمة تشغّل طابعة HP LaserJet 1018 القديمة على أجهزة الماك بمعالجات Apple، وتتيح الطباعة من الآيفون والآيباد عبر الواي فاي.

## المتطلبات

- ماك بمعالج Apple (M1 أو أحدث)، وطابعة موصولة به عبر USB.
- حساب مدير على الماك، واتصال بالإنترنت أثناء التثبيت.

## التثبيت

1. ثبّت أدوات Apple وانتظر حتى تنتهي:

   ```sh
   xcode-select --install
   ```

2. صِل الطابعة وشغّلها. إذا أضافها الماك تلقائيًا فاحذفها من «الطابعات والماسحات الضوئية».
3. افتح Terminal داخل هذا المجلد، ثم اختر أحد الأمرين:

   ```sh
   sudo sh ./install.sh            # الطباعة من الماك فقط
   sudo sh ./install.sh --phones   # الماك مع الآيفون والآيباد
   ```

4. اكتب كلمة مرور الماك. لا تظهر الحروف أثناء الكتابة، وتأكد أن لوحة المفاتيح على الإنجليزية.

**تنبيه:** خيار `--phones` يسمح لأي جهاز على شبكتك بالطباعة دون كلمة مرور. لا تستخدمه على شبكة عامة.

## الطباعة من الآيفون والآيباد

اتصل بشبكة الواي فاي نفسها، ثم: مشاركة ← طباعة ← **HP LaserJet 1018 iPad**. يجب أن يكون الماك مفتوحًا وغير نائم.

## إذا لم تطبع

- افصل كهرباء الطابعة 15 ثانية، ثم شغّلها وانتظر نصف دقيقة.
- صِلها بالماك مباشرة بدل الموزّع (Hub).
- السجل: `/Library/Logs/HP1020/hp1020-fwd.log`

## الإزالة

```sh
sudo sh ./phone-sharing/disable.sh   # إيقاف المشاركة مع الجوالات فقط
sudo sh ./uninstall.sh               # إزالة كل شيء
```

كلاهما يوقف مشاركة الطابعات في الماك كله.

---

## English

Runs the HP LaserJet 1018 on Apple silicon Macs and lets iPhones and iPads print to it over Wi-Fi, through the Mac.

1. Run `xcode-select --install` and wait for it to finish.
2. Connect the printer by USB and switch it on.
3. In this folder run `sudo sh ./install.sh` (Mac only) or `sudo sh ./install.sh --phones` (Mac, iPhone and iPad).

`--phones` lets any device on your local network print without a password. Do not use it on a public network. The Mac must be awake to print from a phone.

Remove with `sudo sh ./uninstall.sh`. To stop phone printing only: `sudo sh ./phone-sharing/disable.sh`. Both turn off printer sharing for the whole Mac.

## Status

- Tested with one HP LaserJet 1018 on macOS 27.2.1 (Apple silicon): the driver and phone sharing were each installed with their own script, then printed from the Mac and from an iPhone. The combined top-level `install.sh` and `uninstall.sh` have not been run end to end.
- The LaserJet 1020 has not been tested with this package.
- Fixed here: with the original driver, the first job after power-on printed and the next one hung until a power cycle. This package switches off the printer's background status reports. After the change, three jobs in a row finished without a restart, one of them after seven idle minutes. This was tested on one printer only.
- Fixed here: after switching the printer off and on within two minutes, the firmware was not sent again and pages vanished without printing.
- macOS warns that printer drivers of this kind will stop working in a future CUPS version.

## Credits and license

- `driver/` is a copy of `hp1020-macos` with two changes (in `src/foo2zjs/foo2zjs.c` and `scripts/hp1020-fwd`, both marked 2026-12-17), from [joredos/hp1018](https://github.com/joredos/hp1018), which did the main work of this package.
- It includes **foo2zjs**, **zjsdecode** and **arm2hpdl** by Rick Richardson, and **JBIG-KIT** by Markus Kuhn.
- `phone-sharing/`, the top-level scripts and this README were added in December 2026 and written with Claude (Anthropic).

License: GPL-2.0-or-later, without any warranty. See [LICENSE](LICENSE).

The printer firmware is © HP. It is **not included** here; the driver's installer downloads it from a [foo2zjs mirror](https://github.com/koenkooi/foo2zjs) and checks its checksum. HP and LaserJet are trademarks of HP Inc. This project is not affiliated with or endorsed by HP or Apple.
