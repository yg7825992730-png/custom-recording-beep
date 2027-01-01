# 各设备怎么用

| 设备 | 能做什么 | 怎么装 |
|---|---|---|
| iPhone / iPad | 录自己的提示语音、试听、导出 | Xcode 选 iOS App 目标，拖入 Sources/，Run 到设备 |
| Mac | 录制、试听、导出，生成提示音脚本 | Xcode 选 macOS App 目标，拖入 Sources/ + Sources/macOS/ |
| Apple Watch | 播放已同步的提示音、震动提醒 | Xcode 加 watchOS App 目标，拖入 Sources/watchOS/，提示音文件放进 Watch App 包 |
| AirPods | 不能装 App，只能当播放/收音设备 | 提示音在 iPhone/Mac/Watch 上播放，声音从 AirPods 出；录制时选 AirPods 麦克风 |

说清楚：AirPods 没有独立装 App 的能力，任何项目都做不到往 AirPods 里装安装包。
iOS/macOS/watchOS 也没有公开接口替换系统通话录音提示音，本项目只制作和播放你自己的提示音。
