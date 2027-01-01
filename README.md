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

## 设备支持
iPhone/iPad、Mac、Apple Watch 都能用，AirPods 当播放/收音设备（不能装 App）。详见 docs/PLATFORMS.md。

## 协议
MIT
