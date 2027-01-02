<div align="center">

<img src="Assets.xcassets/AppIcon.appiconset/icon-1024.png" width="140" alt="CustomBeep 图标">

# CustomBeep

**把录音提示音换成你自己的声音**
录一句「本次通话将录音」，试听、导出，随时换

![iOS](https://img.shields.io/badge/iOS-15%2B-blue)
![macOS](https://img.shields.io/badge/macOS-12%2B-lightgrey)
![watchOS](https://img.shields.io/badge/watchOS-8%2B-green)
![License](https://img.shields.io/badge/license-MIT-yellow)

简体中文 · [English](#english)

</div>

---

## ✨ 功能

- 🎙️ **录自己的提示语音** —— 录制、试听、不满意重录
- 🔊 **生成提示音** —— 不同频率/时长的清脆提示音（`tools/make_beep.py`）
- 📤 **导出分享** —— m4a/wav 文件，分享或存到「文件」
- 📱 **多设备** —— iPhone / iPad / Mac / Apple Watch 界面代码齐全

## 📦 下载安装

到 [Releases](https://github.com/yg7825992730-png/custom-recording-beep/releases) 下载 IPA，
用 Sideloadly 签名安装（免费 Apple ID 签名有效期 7 天，到期重签）。

## 🖥️ 设备与系统支持

| 设备 | 最低系统 | 安装方式 |
|---|---|---|
| iPhone / iPad | iOS 15+ | IPA 签名安装 |
| Mac | macOS 12+ | Xcode 建 macOS 目标编译 .app |
| Apple Watch | watchOS 8+ | Xcode 建 watchOS 目标，随 iPhone 安装 |
| AirPods | — | 不能装 App，只能播放/收音 |

> 没有「所有版本系统都能用」——太老的系统跑不了 SwiftUI；AirPods 也装不了任何 App。上面是能做到的最广范围。详见 [docs/PLATFORMS.md](docs/PLATFORMS.md)。

## ⚠️ 说清楚的限制

iOS 没有公开接口允许 App 替换系统通话录音提示音文件。
本项目只做「制作和导出你自己的提示音」：**提示音保留、对方听得到**，不改系统文件、不用漏洞。
要在通话里用，需要对方同意录音，并用支持自定义提示音的录音方式播放。

## 🛠️ 自己编译

1. 用 Xcode 打开 `CustomBeep.xcodeproj`
2. 选你的 iPhone（或 Any iOS Device 打包），Run / Archive

生成提示音（电脑上）：

```bash
python3 tools/make_beep.py --freq 880 --seconds 0.4 --out beep.wav
```

产品说明书见 [CustomBeep产品说明书.html](CustomBeep产品说明书.html)。

## 📄 协议

MIT

---

<a id="english"></a>

## English

**CustomBeep** lets you record your own call-recording disclosure voice
(e.g. "This call will be recorded"), preview it, and export it as an audio file.
The disclosure tone stays audible to the other party — only the voice is yours.
iOS 15+ / macOS 12+ / watchOS 8+. AirPods cannot install apps.
Note: iOS provides no public API to replace the system call-recording tone;
this project only creates and exports your own tone. MIT license.
