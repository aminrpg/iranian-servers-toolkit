<div align="center">

# 🇮🇷 جعبه‌ابزار سرورهای ایران

**یک اسکریپت تعاملی Bash که تغییر DNS و راه‌اندازی Docker را روی سرورهای ایرانی ساده می‌کند.**

وضعیت سیستم را ببینید، DNS را عوض کنید، Docker را نصب یا به‌روزرسانی کنید و آن را به یک میرور سریع ایرانی وصل کنید — همه از یک منوی ساده‌ی ترمینال، بدون ویرایش دستی فایل‌های پیکربندی.

**🌐 زبان‌ها:** [English](./README.md) · فارسی (همین صفحه)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)
![Platform](https://img.shields.io/badge/platform-Linux-blue.svg)
![Distros](https://img.shields.io/badge/distros-apt%20%7C%20dnf%20%7C%20yum%20%7C%20pacman%20%7C%20zypper-informational.svg)
![Language](https://img.shields.io/badge/made%20with-Bash-121011.svg?logo=gnu-bash&logoColor=white)
![Root](https://img.shields.io/badge/requires-root-red.svg)

</div>

---

<div dir="rtl">

## 📖 چرا این ابزار؟

کار با Docker روی سرورهای میزبانی‌شده در ایران دردسر دارد: Docker Hub اغلب در دسترس نیست و `docker pull` یا گیر می‌کند یا شکست می‌خورد. راه‌حل‌های معمول، تغییر DNS به یک ریزالور بدون تحریم و/یا اتصال Docker به یک میرور محلی است — اما انجام دستی این کارها یعنی ویرایش `/etc/resolv.conf` و `/etc/docker/daemon.json`، ری‌استارت سرویس‌ها و به‌خاطر سپردن چند ده آدرس IP.

این اسکریپت همه‌ی این‌ها را در یک منو جمع کرده است. یک گزینه را انتخاب کنید و ویرایش فایل‌ها، پشتیبان‌گیری و ری‌استارت سرویس‌ها خودکار انجام می‌شود.

## ✨ امکانات

- 📊 **داشبورد وضعیت** — سیستم‌عامل، پکیج‌منیجر، DNS فعلی، نسخه‌ی Docker و بیشتر را یکجا ببینید. هر پروکسی Docker یا رجیستری پکیجی که تغییر کرده باشد با رنگ متمایز مشخص می‌شود تا فوری بدانید چه چیزی از حالت پیش‌فرض عوض شده است.
- 🌐 **تغییر سریع DNS** — جابه‌جایی بین ۱۲ ریزالور محبوب (شکن، رادار، الکترو، بگذر، Google، Cloudflare و بیشتر).
- 💾 **پشتیبان‌گیری خودکار DNS** — پیش از هر تغییر، یک نسخه‌ی زمان‌دار از `/etc/resolv.conf` ذخیره می‌شود.
- ⏪ **بازگردانی از پشتیبان** — پشتیبان‌های ذخیره‌شده را مرور کنید و در یک مرحله به هرکدام برگردید.
- 🐧 **پشتیبانی چند-توزیعه** — تشخیص خودکار `apt`، `dnf`، `yum`، `pacman` یا `zypper`.
- 🐳 **نصب موتور کانتینر با یک فرمان** — Docker (اسکریپت رسمی)، **Kiri** (یک موتور سازگار با Docker، سریع و بدون ماشین‌مجازی، نوشته‌شده با Rust)، و همچنین **Podman، containerd، Buildah و Skopeo** از طریق پکیج‌منیجر تشخیص‌داده‌شده، تا هر رانتایمی را از یک منو راه‌اندازی کنید.
- 🪞 **میرورهای ایرانی رجیستری Docker** — دریافت ایمیج از ۲۰ میرور محلی، با گزینه‌ی حذف دوباره.
- ⚡ **انتخاب خودکار سریع‌ترین میرور** — بنچمارک همه‌ی میرورها روی HTTPS (زمان پاسخ‌دهی به اندپوینت `/v2/` رجیستری) و انتخاب کم‌تأخیرترین؛ حتی وقتی میرور ICMP (`ping`) را مسدود کرده باشد کار می‌کند.
- 🩺 **تست سلامت میرور** — بررسی تأخیر، دسترس‌پذیری HTTP و یک pull واقعی برای میرور تنظیم‌شده.
- ☸️ **میرور containerd / کوبرنتیز** — تنظیم رانتایم containerd (چیزی که نودهای k8s، k3s، RKE2 و CRI کانتینرد واقعاً از آن استفاده می‌کنند) برای دریافت ایمیج از یک میرور ایرانی/ضدتحریم از طریق `/etc/containerd/certs.d` — پوشش Docker Hub، `registry.k8s.io`، `gcr.io`، `quay.io` و بیشتر. تنها `daemon.json` به این‌ها نمی‌رسد.
- 🦭 **میرور Podman** — اتصال Podman (و Buildah/Skopeo/CRI-O که همین پیکربندی را می‌خوانند) به همان میرورهای ایرانی از طریق یک فایل drop-in در `containers-registries.conf.d`. Podman نه `daemon.json` را می‌خواند و نه `certs.d` کانتینرد را، پس تنظیم مخصوص خودش را لازم دارد.
- 🧩 **نصب Docker Compose** — نصب یا به‌روزرسانی افزونه‌ی Compose در یک مرحله.
- 📦 **میرورهای رجیستری پکیج‌ها** — تنظیم **APT، DNF/YUM، Pacman، npm، Yarn، pip، Composer، Go، NuGet و Maven/Gradle** روی میرورهای سریع ایرانی (پیکربندی هر کاربر در خانه‌ی خودش قرار می‌گیرد، نه root).
- 🐙 **پروکسی گیت‌هاب** — عبور `git clone`/fetch از یک پروکسی گیت‌هاب ایرانی وقتی گیت‌هاب کند یا مسدود است (برگشت‌پذیر، با `insteadOf` گیت).
- 🧰 **جعبه‌ابزار راه‌اندازی سرور** — یکجا برای کارهای همیشگی هر VPS تازه‌ی ایرانی: Timezone تهران + NTP ایرانی، فایل Swap، سخت‌سازی SSH، فایروال، پکیج‌های پایه و به‌روزرسانی کامل سیستم.
- 🧪 **دکتر اتصال** — یک بررسی که Docker Hub، GitHub، npm، PyPI و Google را آزمایش می‌کند و بلاک‌های تحریمی `403` را مشخص می‌کند.
- 📡 **بنچمارک DNS** — پینگ همه‌ی ریزالورها، تست توانایی resolve کردن Docker Hub و پیشنهاد سریع‌ترین گزینه‌ی سالم.
- 🔎 **بررسی شبکه (Network Check)** — یک آزمون سه‌لایه‌ی خروجی (resolve کردن DNS، ICMP و HTTP/HTTPS) که برای هر لایه OK/FAILED/RESTRICTED را گزارش می‌دهد تا بفهمید کدام لایه مشکل دارد.
- 💽 **ذخیره برای استفاده‌ی آفلاین** — نصب یک نسخه‌ی محلی دائمی (`/usr/local/bin/iranian-toolkit`) تا دفعه‌ی بعد حتی بدون دسترسی به گیت‌هاب بتوانید ابزار را اجرا کنید.
- 🗂️ **زیرمنوهای مرتب** — دسته‌بندی تمیز (DNS، Docker، رجیستری پکیج‌ها، تشخیص) به‌جای یک فهرست بلند.
- 🔁 **ری‌استارت خودکار سرویس** — اعمال پیکربندی میرور و ری‌استارت دیمن Docker به‌صورت خودکار.
- 🛡️ **ایمن از پایه** — بدون root اجرا نمی‌شود، هر انتخاب منو را اعتبارسنجی می‌کند و پیش از هر تغییر پشتیبان می‌گیرد.

</div>

<div dir="rtl">

## 🚀 شروع سریع

</div>

```bash
# ۱. کلون کردن مخزن
git clone https://github.com/aminrpg/iranian-servers-toolkit.git
cd iranian-servers-toolkit

# ۲. اجرایی‌کردن اسکریپت
chmod +x start.sh

# ۳. اجرا با دسترسی root
sudo ./start.sh
```

<div dir="rtl">

> **نکته:** اسکریپت باید با دسترسی root (با `sudo`) اجرا شود، چون فایل‌های سیستمی (`/etc/resolv.conf`، `/etc/docker/daemon.json`، `/etc/apt/sources.list`) را ویرایش و سرویس Docker را ری‌استارت می‌کند. اگر با کاربر عادی اجرا شود بلافاصله خارج می‌شود.
>
> ابزارهای مخصوص هر کاربر (npm، Yarn، pip) در خانه‌ی **کاربر فراخوان** نوشته می‌شوند — که از طریق `$SUDO_USER` تشخیص داده می‌شود — تا پیکربندی‌ها متعلق به root در مسیر `/root` نباشند.

### اجرای مستقیم (یک خطی)

اگر فقط می‌خواهید بدون نگه‌داشتن مخزن اجرا کنید:

</div>

```bash
sudo bash -c "$(curl -fsSL https://raw.githubusercontent.com/aminrpg/iranian-servers-toolkit/master/start.sh)"
```

<div dir="rtl">

## ⚙️ حالت غیرتعاملی (فلگ‌های خط فرمان)

علاوه بر منوی تعاملی، این ابزار فلگ‌هایی می‌پذیرد تا بتوانید رایج‌ترین کارها را
اسکریپت کنید. **اجرای بدون هیچ فلگی دقیقاً مثل قبل منوی تعاملی را باز می‌کند** —
فلگ‌ها کاملاً افزودنی هستند.

</div>

```bash
# نمایش داشبورد وضعیت
sudo ./start.sh --status

# اعمال یک ارائه‌دهنده‌ی DNS بر اساس نام
sudo ./start.sh --set-dns Shecan

# اعمال یک میرور رجیستری Docker بر اساس میزبان
sudo ./start.sh --docker-mirror docker.arvancloud.ir

# پیش‌نمایش تغییرات بدون دست‌زدن به سیستم (بدون نیاز به root)
./start.sh --dry-run --set-dns Shecan

# رد شدن از تأییدیه‌ها (پاسخ خودکار «بله»)
sudo ./start.sh --set-dns Shecan --no-prompt

# راهنما و نسخه
./start.sh --help
./start.sh --version
```

<div dir="rtl">

| فلگ | کاری که می‌کند |
|------|----------------|
| `--status` | چاپ داشبورد وضعیت سیستم/DNS/Docker. |
| `--set-dns <name>` | اعمال یک ارائه‌دهنده‌ی DNS بر اساس نام (مثلاً `Shecan`). |
| `--docker-mirror [name]` | اعمال یک میرور رجیستری Docker؛ بدون نام، سریع‌ترین را از فهرستی گزیده از میرورهای ایرانیِ بسته‌ها به‌طور خودکار انتخاب می‌کند. |
| `--dry-run` | چاپ آنچه **تغییر می‌کرد** و **هیچ** تغییری در سیستم اعمال نمی‌کند. بدون root کار می‌کند. |
| `--no-prompt` | پاسخ «بله» به تأییدیه‌ها (برای اجرای بدون نظارت). |
| `-h`, `--help` | نمایش راهنما و خروج. |
| `-V`, `--version` | نمایش نسخه و خروج. |

**حالت dry-run هیچ تغییری در سیستم اعمال نمی‌کند.** با `--dry-run` ابزار هر خطی
را که می‌نوشت چاپ می‌کند (و برای Docker، همان `daemon.json` که می‌ساخت و
ری‌استارت سرویسی که اجرا می‌کرد) اما هرگز فایلی نمی‌نویسد، پوشه‌ای نمی‌سازد و
سرویسی را ری‌استارت نمی‌کند.

**ثبت لاگ.** وقتی تغییری به‌صورت غیرتعاملی اعمال می‌شود، یک خط رکورد به فایل لاگ
`/var/log/iranian-toolkit.log` افزوده می‌شود. اگر `/var/log` قابل‌نوشتن نباشد
(مثلاً وقتی با دسترسی root اجرا نمی‌شود)، ثبت لاگ بی‌صدا نادیده گرفته می‌شود.

### 🧪 تست / CI

یکپارچه‌سازی مداوم (CI) روی هر push و pull request اجرا می‌شود. اسکریپت را با
`shellcheck start.sh` بررسی و مجموعه‌ی تست
[bats](https://github.com/bats-core/bats-core) را با `bats tests/` اجرا می‌کند.
برای اجرای تست‌ها به‌صورت محلی به [`tests/README.md`](tests/README.md) مراجعه کنید.

## 🧭 ساختار منو

ابزار به یک منوی اصلی با زیرمنوهای دسته‌بندی‌شده تقسیم شده است:

</div>

```
===== Iranian Servers Toolkit =====
  1) Show Status
  2) DNS Tools
  3) Docker Tools
  4) Package Registries
  5) Server Setup
  6) Diagnostics
  7) Save for Offline Use
  0) Exit
```

<div dir="rtl">

> برای خروج **`0`** را بزنید. اسکریپت یک پیام خداحافظی کوتاه (نام ابزار + سازنده) چاپ می‌کند و با وضعیت `0` (خروج موفق) بسته می‌شود.

### ۱ · نمایش وضعیت (Show Status)
یک داشبورد یک‌صفحه‌ای: سیستم‌عامل، پکیج‌منیجر، کرنل، DNSهای فعلی، تعداد پشتیبان‌های DNS و نسخه‌ی Docker. همچنین وضعیت **پروکسی Docker**، **میرور containerd** (برای نودهای کوبرنتیز)، **میرور Podman** و هر **رجیستری پکیجی** (npm، pip، Maven، Composer، Go، NuGet، پروکسی گیت‌هاب و پکیج‌منیجر سیستم) را نشان می‌دهد — هر موردی که از پیش‌فرض تغییر کرده باشد با برچسب `CHANGED` و رنگ متمایز مشخص می‌شود تا یک‌نگاهه ببینید چه چیزی عوض شده است. اگر چیزی تغییر نکرده باشد، همان را اعلام می‌کند.

### ۲ · ابزارهای DNS

| گزینه | کارکرد |
|--------|--------------|
| **Set DNS** | یک ارائه‌دهنده انتخاب کنید؛ `/etc/resolv.conf` پشتیبان‌گیری و بازنویسی می‌شود. |
| **Restore DNS Backup** | فهرست پشتیبان‌های `/etc/resolv.conf.bak.*` (با زمان) و بازگردانی هرکدام. |
| **DNS Benchmark** | پینگ همه‌ی ریزالورها، تست resolve شدن `registry-1.docker.io` و پیشنهاد سریع‌ترین. |

### ۳ · ابزارهای Docker

| گزینه | کارکرد |
|--------|--------------|
| **Install Docker** | به‌روزرسانی پکیج‌ها، نصب `curl` و سپس نصب Docker از `get.docker.com`. اگر نصب باشد رد می‌شود. |
| **Update Docker** | اجرای دوباره‌ی نصب‌کننده‌ی رسمی برای به‌روزرسانی Docker. |
| **Install Kiri** | نصب [Kiri](https://runkiri.com) از طریق `install.sh` رسمی‌اش — یک موتور Docker سریع و بدون ماشین‌مجازی که با Rust نوشته شده، مستقیماً روی کرنل سرور به‌صورت سرویس systemd (`kiri.service`) اجرا می‌شود و Docker Engine API را می‌فهمد (پس `docker`، Compose و buildx بدون تغییر رویش کار می‌کنند). اگر نصب باشد رد می‌شود و یادآوری می‌کند کاربر را به گروه `kiri` اضافه کنید. |
| **Install Podman** | نصب Podman از طریق پکیج‌منیجر تشخیص‌داده‌شده. اگر نصب باشد رد می‌شود. |
| **Install containerd** | نصب رانتایم containerd، ساخت `/etc/containerd/config.toml` پیش‌فرض در صورت نبود و فعال‌کردن سرویس. ابتدا `containerd` سپس `containerd.io` را امتحان می‌کند. |
| **Install Buildah & Skopeo** | نصب Buildah و Skopeo (بقیه‌ی مجموعه‌ی containers که همان `registries.conf` پادمن را به اشتراک می‌گذارند). |
| **Fix Blocked APT Sources (403)** | اسکن همه‌ی فایل‌های APT برای دامنه‌های شناخته‌شده‌ی بلاک‌شده در ایران و رفع آن‌ها. منابع **GitLab CE** (به `packages.gitlab.com`) به [میرور Framasoft](https://apt.gitlab.mirror.framasoft.org) بازنویسی می‌شوند. **GitLab EE** و **BigBlueButton** (به `ubuntu.bigbluebutton.org`) میرور عمومی ندارند — تابع گزینه‌های DNS را توضیح داده و پیشنهاد می‌دهد تا پاسخ خطا از `apt update` حذف شود. پیش از هر تغییر از فایل‌ها پشتیبان می‌گیرد. |
| **Install Docker Compose** | نصب یا به‌روزرسانی `docker-compose-plugin`. |
| **Set Docker Proxy** | انتخاب میرور (یا انتخاب خودکار سریع‌ترین)، نوشتن `/etc/docker/daemon.json` و ری‌استارت Docker. |
| **Reset Docker Proxy** | حذف میرور از `daemon.json` (با پشتیبان‌گیری) و ری‌استارت Docker. |
| **Set containerd / K8s Mirror** | تنظیم رانتایم **containerd** (نودهای کوبرنتیز، k3s، RKE2، CRI کانتینرد) از طریق `/etc/containerd/certs.d`، فعال‌سازی `config_path` و ری‌استارت containerd. گزینه‌ها: درگاه جامع XODNS (همه‌ی رجیستری‌ها با fallback `_default` کانتینرد)، `registry.k8s.io`، Docker Hub یا یک میرور Docker Hub ایرانی. |
| **Reset containerd / K8s Mirror** | حذف همه‌ی فایل‌های میرور از `/etc/containerd/certs.d` (ابتدا پشتیبان کل درخت) و ری‌استارت containerd. |
| **Set Podman Mirror** | نوشتن یک فایل drop-in در `containers-registries.conf.d` تا **Podman** (و Buildah/Skopeo/CRI-O) از یک میرور ایرانی ایمیج بکشد. همان فهرست میرور containerd؛ درگاه جامع، `docker.io`، `registry.k8s.io`، `gcr.io`، `quay.io` و `nvcr.io` را یکجا نگاشت می‌کند. بدون نیاز به ری‌استارت. |
| **Reset Podman Mirror** | حذف فایل drop-in میرور Podman (با نگه‌داشتن یک پشتیبان زمان‌دار). |
| **Test Mirror Health** | گزارش تأخیر، دسترس‌پذیری HTTP و یک pull واقعی `hello-world` برای میرور تنظیم‌شده. |
| **Run Watchtower** | اجرای `nickfedor/watchtower:latest` به عنوان یک کانتینر پس‌زمینه که همه‌ی کانتینرهای در حال اجرا را رصد کرده و هر گاه ایمیج جدیدتری موجود شود، آن‌ها را به‌طور خودکار pull و ری‌استارت می‌کند. بازه‌ی بررسی (پیش‌فرض ۲۴ ساعت) و حذف ایمیج‌های قدیمی پس از آپدیت قابل تنظیم است. |

### ۴ · رجیستری پکیج‌ها

| گزینه | کارکرد |
|--------|--------------|
| **Set APT Mirror** | بازنویسی `sources.list` به یک میرور ایرانی (ArvanCloud، IranServer، Pardisco، آرشیو Ubuntu IR، Liara، HostIran، دانشگاه شریف، دانشگاه تهران، IUT) با پشتیبان‌گیری. |
| **Set DNF/YUM Mirror** | تغییر `baseurl` مخازن فدورا/راکی/CentOS به یک میرور ایرانی (ابتدا پشتیبان `/etc/yum.repos.d`). |
| **Set Pacman Mirror** | افزودن خط `Server` ایرانی به ابتدای `/etc/pacman.d/mirrorlist` در آرچ/منجارو با پشتیبان‌گیری. |
| **Set npm Registry** | تنظیم رجیستری npm روی یک میرور ایرانی (با `npm config` یا `~/.npmrc`). |
| **Set pip (PyPI) Mirror** | نوشتن `~/.config/pip/pip.conf` با `index-url` ایرانی و `trusted-host`. |
| **Set Yarn Registry** | تنظیم رجیستری Yarn روی یک میرور ایرانی (از همان فهرست npm). |
| **Set Composer Mirror** | اتصال مخزن Packagist در Composer (PHP) به یک میرور ایرانی (با `composer config -g`). |
| **Set Go Proxy (GOPROXY)** | تنظیم `GOPROXY` روی یک پروکسی ماژول ایرانی با `go env -w` (با حفظ `,direct`). |
| **Set NuGet Mirror** | افزودن یک source دات‌نت با نام `iran-mirror` از طریق `dotnet nuget add source`. |
| **Set Maven Mirror** | نوشتن یک `<mirror>` در `~/.m2/settings.xml` برای Maven/Gradle با پشتیبان‌گیری. |
| **Set GitHub Proxy** | عبور `git clone`/fetch از یک پروکسی گیت‌هاب ایرانی با `insteadOf` گیت (کاملاً برگشت‌پذیر). |

### ۵ · راه‌اندازی سرور (Server Setup)

کارهای رایج اولین اجرای یک سرور تازه. گزینه‌های پرخطرتر قبل از اعمال تأیید می‌گیرند و از هر فایلی که تغییر می‌دهند پشتیبان می‌سازند.

| گزینه | کارکرد |
|--------|--------------|
| **Set Timezone & NTP (Tehran)** | تنظیم منطقه‌ی زمانی روی `Asia/Tehran` و اتصال همگام‌سازی ساعت به سرورهای NTP ایرانی (`ntp.day.ir`، `ir.pool.ntp.org`). |
| **Create / Enable Swap** | ساخت فایل swap به اندازه‌ی دلخواه، فعال‌سازی آن و پایدارسازی در `/etc/fstab` (ابتدا پشتیبان fstab گرفته می‌شود). |
| **Harden SSH** | به‌صورت اختیاری: تغییر پورت SSH، افزودن کلید عمومی و غیرفعال‌کردن ورود با پسورد — همراه با هشدار قفل‌شدن، تست پیکربندی (`sshd -t`) و پشتیبان‌گیری/بازگردانی خودکار. |
| **Setup Firewall** | پیکربندی UFW (دبیان/اوبونتو) یا firewalld (خانواده‌ی RHEL) برای اجازه‌ی SSH/HTTP/HTTPS و فعال‌سازی آن؛ در نبود فایروال، نصب UFW را پیشنهاد می‌دهد. |
| **Install Base Packages** | نصب ابزارهای پرکاربرد: `curl wget git vim htop unzip ca-certificates nano net-tools`. |
| **Full System Update** | به‌روزرسانی فهرست پکیج‌ها و ارتقای همه‌ی پکیج‌های نصب‌شده با پکیج‌منیجر تشخیص‌داده‌شده. |

> ⚠️ گزینه‌های **Harden SSH** و **Setup Firewall** تنظیمات دسترسی از راه دور را تغییر می‌دهند. نشست SSH فعلی را باز نگه دارید و پیش از بستن آن یک اتصال **تازه** را تست کنید — و قبل از جابه‌جایی، پورت جدید SSH را در فایروال باز کنید.

### ۶ · تشخیص (Diagnostics)

| گزینه | کارکرد |
|--------|--------------|
| **Connectivity Doctor** | بررسی Docker Hub، GitHub، npm، PyPI، Google و `get.docker.com`؛ تشخیص بلاک `403` از عدم دسترسی. |
| **DNS Benchmark** | همان بنچمارک ریزالور که در ابزارهای DNS موجود است. |
| **Test Docker Mirror Health** | همان تست سلامت میرور که در ابزارهای Docker موجود است. |
| **Network Check** | آزمون سه‌لایه‌ی خروجی: resolve کردن DNS (با `getent`/`host`/`nslookup`)، دسترس‌پذیری ICMP (`ping 4.2.2.4`) و خروجی HTTP/HTTPS (`curl https://www.google.com`). برای هر لایه `OK` / `FAILED` / `RESTRICTED` چاپ می‌کند تا بفهمید کدام لایه خراب است. |

### ۷ · ذخیره برای استفاده‌ی آفلاین (Save for Offline Use)

| گزینه | کارکرد |
|--------|--------------|
| **Save for Offline Use** | یک نسخه‌ی محلی دائمی از ابزار را در مسیر `/usr/local/bin/iranian-toolkit` نصب و آن را اجرایی می‌کند تا دفعه‌ی بعد حتی وقتی گیت‌هاب در دسترس نیست بتوانید آن را اجرا کنید. اسکریپت در حال اجرا را کپی می‌کند؛ اگر ابزار با `curl … \| sudo bash` اجرا شده باشد (فایلی روی دیسک نیست)، به دانلود نسخه‌ی خام از گیت‌هاب برمی‌گردد. اگر نصب قبلی وجود داشته باشد، ابتدا در `…bak.YYYYMMDD_HHMMSS` پشتیبان گرفته می‌شود. دفعه‌ی بعد با `sudo iranian-toolkit` به‌صورت آفلاین اجرایش کنید. |

</div>

<div dir="rtl">

## 🌐 ارائه‌دهندگان DNS پشتیبانی‌شده

ریزالورهای «هوشمند» ایرانی بسیاری از سرویس‌های توسعه‌دهندگان (Docker Hub، npm، Google و…) را باز می‌کنند. از منوی **Set DNS** هرکدام را انتخاب کنید:

</div>

| Provider | Nameservers |
|----------|-------------|
| Shecan | `178.22.122.100`, `185.51.200.2` |
| Shecan Pro | `178.22.122.101`, `185.51.200.1` |
| Radar | `10.202.10.10`, `10.202.10.11` |
| Electro | `78.157.42.100`, `78.157.42.101` |
| Begzar | `185.55.226.26`, `185.55.226.25` |
| DNSPro | `87.107.110.109`, `87.107.110.110` |
| 403 | `10.202.10.202`, `10.202.10.102` |
| XODNS | `85.208.255.182`, `85.208.255.71` |
| Bertina | `193.186.32.32` |
| DynX | `10.70.95.150`, `10.70.95.162` |
| Google | `8.8.8.8`, `8.8.4.4` |
| Cloudflare | `1.1.1.1`, `1.0.0.1` |
| **Reset to Default** | بازگردانی `127.0.0.53` (systemd-resolved) |

<div dir="rtl">

> پیش از هر تغییر، فایل فعلی `/etc/resolv.conf` در مسیر `/etc/resolv.conf.bak.YYYYMMDD_HHMMSS` کپی می‌شود تا همیشه قابل بازگردانی باشد.

</div>

<div dir="rtl">

## 🪞 میرورهای رجیستری Docker پشتیبانی‌شده

وقتی Docker Hub کند یا مسدود است، این میرورهای ایرانی دریافت ایمیج را واسطه می‌کنند. یکی را از منوی **Set Docker Proxy** انتخاب کنید یا بگذارید اسکریپت همه را بنچمارک کند و سریع‌ترین را بردارد:

</div>

| Mirror | Mirror |
|--------|--------|
| `docker.kernel.ir` | `docker.abrha.net` |
| `focker.ir` | `mirror-docker.runflare.com` |
| `registry.docker.ir` | `registry.podspace.ir` |
| `docker.arvancloud.ir` | `docker.parspack.com` |
| `docker.haiocloud.com` | `docker.sotoon.ir` |
| `docker.iranserver.com` | `docker.derak.cloud` |
| `docker.mobinhost.com` | `docker.snapp.ir` |
| `hub.mecan.ir` | `docker.nrp.co` |
| `docker-mirror.liara.ir` | `ghcr-mirror.liara.ir` |
| `mirrors.pardisco.co` | `mirror2.chabokan.net` |

<div dir="rtl">

⚡ **انتخاب خودکار سریع‌ترین میرور** — در منوی میرور گزینه‌ی `00` را بزنید. اسکریپت هر میرور را روی **HTTPS** می‌سنجد؛ یعنی زمان پاسخ‌دهی به اندپوینت `/v2/` رجیستری را با `curl … https://<host>/v2/` اندازه می‌گیرد، تأخیر هرکدام را برحسب میلی‌ثانیه گزارش می‌دهد و کم‌تأخیرترین را تنظیم می‌کند. پاسخ HTTP `401`/`404` همچنان یعنی میزبان در دسترس است (رجیستری‌ها به‌طور معمول این کدها را برمی‌گردانند)؛ تنها شکست اتصال یا تایم‌اوت به‌معنای عدم دسترسی است. این روش جایگزین بنچمارک قدیمی ICMP (`ping`) شده است، چون بسیاری از میرورها ping را مسدود می‌کنند ولی به API رجیستری پاسخ می‌دهند.

میرور انتخاب‌شده این‌گونه در `/etc/docker/daemon.json` نوشته می‌شود:

</div>

```json
{
  "registry-mirrors": ["https://docker.arvancloud.ir"]
}
```

<div dir="rtl">

سپس Docker به‌صورت خودکار با `systemctl restart docker` ری‌استارت می‌شود تا تغییر اعمال شود.

## ☸️ میرور رجیستری containerd / کوبرنتیز

نودهای کوبرنتیز از طریق دیمن Docker ایمیج نمی‌کشند — مستقیماً با **containerd** (یا CRI-O / Podman) حرف می‌زنند، بنابراین `/etc/docker/daemon.json` هیچ اثری روی pullهای `kubeadm`، k3s، RKE2 یا `crictl` ندارد. گزینه‌ی **Set containerd / K8s Mirror** (در بخش ابزارهای Docker) این را با نوشتن `hosts.toml` بومی containerd در `/etc/containerd/certs.d`، فعال‌کردن `config_path` در `/etc/containerd/config.toml` و ری‌استارت containerd حل می‌کند.

منو به دو گروه تقسیم شده است. سه گزینه‌ی اول درگاه‌های [XODNS](https://xodns.net) هستند که **همه‌ی** رجیستری‌ها (یا کل رجیستری کوبرنتیز) را پوشش می‌دهند؛ بقیه همان میرورهای Docker Hub ایرانی (همان فهرست پروکسی دیمن Docker) هستند که به `docker.io` محدود شده‌اند:

| گزینه | میزبان میرور | رجیستری مقصد |
|--------|-------------|--------------------|
| **XODNS Universal (all registries)** | `mirror.xodns.net` | `_default` — همه‌ی رجیستری‌ها یکجا (Docker Hub، `registry.k8s.io`، `gcr.io`، `quay.io`، `nvcr.io`، `registry.gitlab.com`، Helm…) با fallback `?ns=` کانتینرد |
| **XODNS Kubernetes** | `k8s-mirror.xodns.net` | `registry.k8s.io` |
| **XODNS Docker Hub** | `docker-mirror.xodns.net` | `docker.io` |
| **GitLab Registry (Liara)** | `gitlab-mirror.liara.ir` | `registry.gitlab.com` |
| **GitLab Registry (mirrorlist.ir)** | `gitlab.mirrorlist.ir` | `registry.gitlab.com` |
| **میرورهای Docker Hub ایرانی** | `docker.arvancloud.ir`، `focker.ir`، `mirrors.pardisco.co`، `docker.iranserver.com`، `mirror-docker.runflare.com` و بقیه‌ی فهرست پروکسی | فقط `docker.io` |

> **چرا این تفکیک؟** هر فایل `hosts.toml` در کانتینرد فقط یک رجیستری مقصد را نگاشت می‌کند. تنها میروری که صراحتاً از آینه‌سازی چندرجیستری پشتیبانی کند می‌تواند `registry.k8s.io`/`gcr.io`/`quay.io` را سرو کند — به همین دلیل این‌ها به درگاه‌های جامع/کوبرنتیز XODNS محدود شده‌اند. میرورهای Docker Hub ایرانی هم ارائه می‌شوند، اما فقط برای `docker.io`؛ اشاره‌دادن آن‌ها به `registry.k8s.io` صرفاً شکست می‌خورد.

گزینه‌ی جامع یک فایل واحد `_default/hosts.toml` می‌نویسد:

```toml
# /etc/containerd/certs.d/_default/hosts.toml
server = "https://_default"

[host."https://mirror.xodns.net"]
  capabilities = ["pull", "resolve"]
```

پس از آن با این دستور تست کنید:

```bash
crictl pull registry.k8s.io/pause:3.10
```

> **Reset containerd / K8s Mirror** همه‌ی فایل‌های زیر `/etc/containerd/certs.d` را حذف می‌کند (ابتدا کل درخت پشتیبان می‌شود) و containerd را ری‌استارت می‌کند. نقاط میرور XODNS از [xodns.net](https://xodns.net) گرفته شده‌اند؛ برای افزودن میرور دلخواه، آرایه‌های `containerd_mirror_*` در بالای `start.sh` را ویرایش کنید.
>
> دی‌ان‌اس XODNS فقط به آی‌پی‌های **ثبت‌شده** پاسخ می‌دهد. اگر کلاستر آی‌پی خروجی متغیر دارد، آن را از پنل XODNS ثبت‌شده نگه دارید (یک وب‌هوک `sync-ip` دارند که می‌توانید از cron یا یک قدم CI صدا بزنید). آن توکن مخصوص هر حساب است و این ابزار آن را ذخیره نمی‌کند.

</div>

<div dir="rtl">

## 🦭 میرور رجیستری Podman

پادمن (و بقیه‌ی مجموعه‌ی [github.com/containers](https://github.com/containers) — **Buildah، Skopeo، CRI-O**) نه `/etc/docker/daemon.json` را می‌خواند و نه `certs.d` کانتینرد را. پیکربندی مخصوص خودش را در `containers-registries.conf` دارد. گزینه‌ی **Set Podman Mirror** (در بخش ابزارهای Docker) یک فایل drop-in در `/etc/containers/registries.conf.d/001-iran-mirror.conf` می‌نویسد و `registries.conf` اصلی شما را دست‌نخورده می‌گذارد.

**همان فهرست میرور** گزینه‌ی containerd ارائه می‌شود. برای هر رجیستری مقصد یک بلاک pull-through می‌نویسد:

```toml
# /etc/containers/registries.conf.d/001-iran-mirror.conf
[[registry]]
prefix = "docker.io"
location = "docker.io"

[[registry.mirror]]
location = "docker-mirror.xodns.net"
```

چون Podman معادل fallback `_default` کانتینرد را ندارد، انتخاب درگاه **XODNS Universal** یک بلاک جداگانه برای `docker.io`، `registry.k8s.io`، `gcr.io`، `quay.io` و `nvcr.io` می‌نویسد که همگی به `mirror.xodns.net` اشاره می‌کنند. میرورهای Docker Hub ایرانی مثل قبل فقط به `docker.io` محدود می‌شوند.

نیازی به ری‌استارت سرویس نیست — Podman این پیکربندی را در هر pull دوباره می‌خواند. تست کنید با:

```bash
podman pull docker.io/library/nginx:alpine
```

> **Reset Podman Mirror** فقط فایل drop-in را حذف می‌کند (با نگه‌داشتن یک پشتیبان زمان‌دار). فایل اصلی `/etc/containers/registries.conf` هرگز تغییر نمی‌کند.

## ⚡ Kiri — یک موتور Docker سریع و بدون ماشین‌مجازی

[Kiri](https://runkiri.com) یک جایگزین سبک و متن‌باز ([Apache-2.0](https://github.com/libracoder/kiri)) برای موتور Docker است که با Rust نوشته شده. روی لینوکس **مستقیماً روی کرنل سرور** اجرا می‌شود — بدون ماشین‌مجازی، بدون `dockerd`، بدون `containerd` و بدون shim — و هر کانتینر را با یک `clone3` می‌سازد. چون Docker Engine API را می‌فهمد، همان `docker` CLI و Compose و buildx فعلی‌تان بدون تغییر رویش کار می‌کنند.

گزینه‌ی **Install Kiri** (در بخش ابزارهای Docker) نصب‌کننده‌ی رسمی Kiri را اجرا می‌کند:

```bash
curl -fsSL https://runkiri.com/install.sh | bash
```

این نصب‌کننده `.deb` یا `.rpm` مناسب پردازنده‌ی شما (x86-64 یا ARM) را انتخاب و بررسی می‌کند و Kiri را به‌صورت یک **سرویس systemd** نصب می‌کند (`kiri.service`، سوکت روی `/run/kiri/docker.sock` با مالکیت گروه `kiri`). پس از نصب، کاربرتان را به گروه اضافه کنید و تستش کنید:

```bash
sudo usermod -aG kiri "$USER"   # سپس خروج و ورود دوباره
docker run --rm hello-world
```

چون Kiri به Docker Engine API پاسخ می‌دهد و `daemon.json` را می‌خواند، گزینه‌ی **Set Docker Proxy** هم رویش کار می‌کند — دقیقاً مثل Docker می‌توانید آن را به یک میرور ایرانی رجیستری وصل کنید.

> **پیش‌نیازها:** یک لینوکس x86-64 یا ARM با `systemd` (دبیان/اوبونتو برای `.deb`؛ فدورا/RHEL/openSUSE برای `.rpm`). Kiri در مرحله‌ی بتاست. اگر `install.sh` نتوانست پکیج را دریافت کند، یکی را از [runkiri.com/releases](https://runkiri.com/releases/) بگیرید و با `sudo apt install ./kiri_<version>_amd64.deb` نصب کنید. یک نسخه‌ی `kiri-lite` (فقط موتور) هم برای ماشینی که از قبل `docker` CLI دارد موجود است.

## 📦 میرورهای رجیستری پکیج پشتیبانی‌شده

در منوی **Package Registries**. هر گزینه پیش از تغییر پشتیبان می‌گیرد و هر فهرست یک گزینه‌ی **Reset to Official** برای بازگشت دارد.

| ابزار | میرورهای ارائه‌شده | فایل تغییریافته |
|------|-----------------|----------------|
| **APT** | ArvanCloud، IranServer، Pardisco، آرشیو Ubuntu IR، Liara، HostIran، دانشگاه شریف، دانشگاه تهران، IUT | `/etc/apt/sources.list` (یا `ubuntu.sources`) |
| **DNF/YUM** | ArvanCloud، IUT، Zero-One Cloud | `/etc/yum.repos.d/*.repo` |
| **Pacman** | ArvanCloud، IUT، Zero-One Cloud | `/etc/pacman.d/mirrorlist` |
| **npm** | Runflare، Kargadan | `npm config` / `~/.npmrc` |
| **Yarn** | Runflare، Kargadan | `yarn config` |
| **pip** | Runflare، Kargadan، ArvanCloud | `~/.config/pip/pip.conf` |
| **Composer** | Liara، Kargadan | `composer config -g` |
| **Go** | Liara، Kargadan | `go env -w GOPROXY` |
| **NuGet** | Kargadan، Pardisco | source دات‌نت با نام `iran-mirror` |
| **Maven/Gradle** | Myket، Kargadan | `~/.m2/settings.xml` |
| **GitHub** | IranGit، theazizi | گیت `url.<proxy>.insteadOf` (پیکربندی کاربر) |

> نام میزبان میرورها فهرستی گزینش‌شده از میرورهای ایرانی است. اگر ابزار مربوط (`composer`، `go`، `dotnet` و…) نصب نباشد یا سیستم توزیع متناظر نباشد، آن گزینه به‌آرامی رد می‌شود. برای تغییر یا افزودن میرور، آرایه‌های بالای `start.sh` را ویرایش کنید — به [راهنمای مشارکت](./CONTRIBUTING.fa.md) نگاه کنید.
>
> بسیاری از میزبان‌های میرور ایرانی فقط از شبکه‌های داخل ایران در دسترس‌اند، پس میزبانی که از بیرون ایران پاسخ نمی‌دهد لزوماً خراب نیست.

## 🩺 تشخیص

- **دکتر اتصال** — به هر نقطه‌ی کلیدی یک `curl` با تایم‌اوت کوتاه می‌زند و نتیجه را دسته‌بندی می‌کند: `OK`، `reachable (401)`، `HTTP 403 (likely sanction block)` یا `unreachable / blocked`.
- **بنچمارک DNS** — سرور اصلی هر ریزالور را پینگ می‌کند و با `nslookup`/`dig` بررسی می‌کند که آیا `registry-1.docker.io` را resolve می‌کند، سپس سریع‌ترین گزینه‌ی سالم را پیشنهاد می‌دهد.
- **تست سلامت میرور** — بررسی می‌کند میروری که از قبل تنظیم کرده‌اید واقعاً سرتاسر کار می‌کند (تأخیر که روی HTTPS و با زمان پاسخ به اندپوینت `/v2/` رجیستری سنجیده می‌شود + دسترس‌پذیری HTTP + یک pull واقعی).
- **بررسی شبکه (Network Check)** — یک آزمون سه‌لایه‌ی خروجی: resolve کردن `google.com`، دسترس‌پذیری ICMP به `4.2.2.4` و خروجی HTTP/HTTPS به `www.google.com`. هر لایه `OK`، `FAILED` یا `RESTRICTED` چاپ می‌کند تا مشخص شود مشکل از DNS، مسیریابی یا فیلتر HTTP است.

</div>

<div dir="rtl">

## ✅ پیش‌نیازها

- یک توزیع لینوکس با یکی از این پکیج‌منیجرها: **apt** (دبیان/اوبونتو)، **dnf**/**yum** (فدورا/RHEL/CentOS)، **pacman** (آرچ) یا **zypper** (openSUSE).
- وجود `systemd` (`systemctl`) برای مرحله‌ی ری‌استارت سرویس Docker.
- دسترسی **root** (`sudo`).
- در دسترس بودن `curl`، `ping` و `awk` (اسکریپت در صورت نبود `curl` آن را خودکار نصب می‌کند).
- **Bash نسخه‌ی ۴٫۳ به بالا** (برای انتخابگر رجیستری‌ها). روی همه‌ی سرورهای مدرن لینوکس استاندارد است.
- **اختیاری:** `jq` (ریست تمیزتر پراکسی Docker)، `nslookup` یا `dig` (تست resolve در بنچمارک DNS) و ابزار مربوط به هر رجیستری (`npm`، `yarn`، `pip`، `composer`، `go`، `dotnet`، `mvn`). اسکریپت هر گزینه‌ای که ابزارش نصب نباشد را رد می‌کند.

> نصب‌کننده‌ی رسمی `get.docker.com` از توزیع‌های اصلی بالا پشتیبانی می‌کند. روی توزیع پشتیبانی‌نشده، اسکریپت اطلاع می‌دهد و نصب را رد می‌کند.

## 🩺 عیب‌یابی

- **«Please run this script as root»** — دوباره با `sudo ./start.sh` اجرا کنید.
- **تغییر DNS اعمال نماند** — برخی سیستم‌ها `/etc/resolv.conf` را با `systemd-resolved` یا NetworkManager مدیریت می‌کنند و ممکن است بازنویسی کنند. در صورت نیاز از `/etc/resolv.conf.bak.*` بازگردانی کنید.
- **Docker بعد از تنظیم میرور ری‌استارت نشد** — دستی `sudo systemctl restart docker` را اجرا و با `sudo journalctl -u docker` خطاها را بررسی کنید.
- **همه‌ی میرورها در انتخاب خودکار تایم‌اوت می‌دهند** — شبکه‌ی شما ممکن است ICMP (`ping`) را مسدود کند؛ میرور را دستی انتخاب کنید.

## 🤝 مشارکت

مشارکت‌ها بسیار استقبال می‌شوند — یک ریزالور DNS تازه، یک میرور سریع‌تر، رفع باگ یا بهبود مستندات. راهنمای کامل در **[CONTRIBUTING.fa.md](./CONTRIBUTING.fa.md)** آمده است.

باگ‌ها و درخواست امکانات را از طریق [issue tracker](https://github.com/aminrpg/iranian-servers-toolkit/issues) گزارش کنید.

## 🙏 قدردانی

- نصب Docker از اسکریپت رسمی [get.docker.com](https://get.docker.com) استفاده می‌کند.
- [**Kiri**](https://runkiri.com) یک موتور سازگار با Docker و متن‌باز ([Apache-2.0](https://github.com/libracoder/kiri)) ساخته‌ی libracoder است؛ نصب از `runkiri.com/install.sh` رسمی استفاده می‌کند.

## 📜 مجوز

تحت **مجوز MIT** منتشر شده — رایگان برای استفاده‌ی شخصی و تجاری. متن کامل در [`LICENSE`](./LICENSE).

## 👤 سازنده

ساخته‌شده با ❤️ توسط **امین سپهری**

- 📍 موقعیت: تهران، ایران
- 🌐 وب‌سایت: [AminSepehri.com](http://AminSepehri.com)

## 📬 ارتباط

| پلتفرم | لینک |
|----------|------|
| 🐙 GitHub | [@aminrpg](https://github.com/aminrpg) |
| 🐦 X / Twitter | [@AMIN_RPG](https://twitter.com/AMIN_RPG) |
| 🌐 وب‌سایت | [AminSepehri.com](http://AminSepehri.com) |

</div>

---

<div align="center">

⭐ **اگر این ابزار دردسرتان را کم کرد، به مخزن یک ستاره بدهید!** ⭐

</div>
