# CustomBeep — 自定义录音提示音

把录音提示音换成自己的声音：录一句「本次通话将录音」，或生成一段清脆的提示音，导出成音频文件。
提示音保留、对方听得到，只是声音由你定。

## 能做什么
- 录制自己的提示语音，试听、重录
- 生成不同频率/时长的提示音（tools/make_beep.py）
- 导出 m4a/wav 文件，分享或存到「文件」

## 说清楚的限制
iOS 没有公开接口允许 App 替换系统通话录音提示音文件。
本项目只做「制作和导出你自己的提示音」，不改系统文件、不用漏洞。
要在通话里用，需要对方同意录音，并用支持自定义提示音的录音方式播放。

## 怎么跑
1. Xcode 新建 iOS App（SwiftUI），把 Sources/ 里的文件拖进去
2. Info.plist 加麦克风权限说明：Privacy - Microphone Usage Description
3. 选你的 iPhone，Run

生成提示音（电脑上）：
    python3 tools/make_beep.py --freq 880 --seconds 0.4 --out beep.wav

## 设备与系统支持
| 设备 | 最低系统 | 安装包 |
|---|---|---|
| iPhone / iPad | iOS 15+ | IPA（未签名版需 Sideloadly 签名，免费签名 7 天）|
| Mac | macOS 12+ | Xcode 建 macOS 目标编译 .app |
| Apple Watch | watchOS 8+ | Xcode 建 watchOS 目标，随 iPhone 安装 |
| AirPods | — | 不能装 App，只能播放/收音，声音从 AirPods 出 |

说清楚：没有「所有版本系统都能用」——太老的系统跑不了 SwiftUI；AirPods 也装不了任何 App。上面是能做到的最广范围。
详见 docs/PLATFORMS.md，说明书见 CustomBeep产品说明书.html。

## 协议
MIT
