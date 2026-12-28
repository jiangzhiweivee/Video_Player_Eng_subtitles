# 英文视频自定义字幕工具

专为英文学习者设计的本地视频字幕工具，支持实时英文字幕生成、字幕样式自定义，可自由控制原生字幕显示，适合观看英文视频、网课、纪录片时进行沉浸式听力练习。

## 项目简介

这是一个纯前端实现的实时字幕播放器，支持本地视频文件播放和浏览器窗口/屏幕共享，通过本地 ASR 模型实时生成英文字幕。字幕按句末标点与语音端点自然断句，画面悬浮字幕与右侧字幕列表可独立开关、独立调节字号，并支持一键隐藏原生字幕，帮助英文学习者控制听力难度。所有音频识别均在本地浏览器完成，无需上传云端。

## 适用场景

- 🎬 英文影视剧、纪录片观看，自定义字幕大小、字体和显示方式
- 📚 英文网课、演讲、教程的听力练习，可隐藏原生字幕做精听
- 🎧 实时生成英文字幕，支持导出字幕文件用于复盘学习
- 🖥️ 任意桌面窗口/浏览器视频的实时字幕补充

## 核心功能

- 🎬 **双源输入**：支持本地视频文件播放 + 浏览器窗口/屏幕共享捕获（共享时预览静音，避免双份音频回音，不影响识别）
- 🎤 **本地 ASR 识别**：基于 sherpa-onnx WebAssembly 实现端侧语音识别，数据不出本地
- ✂️ **自然断句**：无强制字数门禁，仅在句末标点与 ASR 端点处切分，字幕按短句逐句替换，贴合看视频的阅读节奏
- 🎨 **自定义样式**：画面字幕与右侧字幕列表字号独立可调；支持字幕颜色、行距、背景透明度、11 种预置字体下拉选择
- 🔘 **双区独立开关**：可分别开关「视频画面悬浮字幕」与「右侧字幕列表」
- 🔄 **列表自动跟随**：右侧字幕列表平滑滚动跟随最新句子，手动向上翻阅历史时自动暂停跟随
- 📐 **可拖动布局**：左右面板、配置区与字幕区之间均可通过分隔条拖动调整大小
- 📝 **原生字幕开关**：支持软字幕一键隐藏，方便进行无字幕听力练习
- 💾 **字幕导出**：支持导出 SRT 和 JSON 格式字幕文件，时间戳按真实起止时刻记录
- 🛡️ **环境自检测**：自动检测浏览器安全上下文，提前提示屏幕共享兼容性问题

## 运行环境

- 浏览器：Chrome 94+ / Edge 94+（推荐，需支持 WebAssembly SIMD）
- 协议：必须通过 `http://localhost` 或 `https` 访问（`file://` 协议不支持屏幕共享和 WASM 部分功能）
- 本地服务：Python 3+（用于启动本地 HTTP 服务）

## 快速开始

### 1. 下载项目

```bash
git clone https://github.com/jiangzhiweivee/Video_Player_Eng_subtitles.git
cd Video_Player_Eng_subtitles
```

### 2. 启动（二选一）

**方式 A：双击 `start.bat`（Windows，推荐）**

自动启动本地 HTTP 服务并在默认浏览器打开 `http://localhost:8000`；若 8000 端口已有服务在运行，则直接打开浏览器。需已安装 Python 3 并加入 PATH。关闭最小化的「Local Subtitle Server」窗口即可停止服务。

**方式 B：手动命令**

```bash
# Python 3
python -m http.server 8000

# 或 Node.js
npx serve .
```

然后浏览器打开 `http://localhost:8000`，选择本地视频或共享窗口，点击「开始本地识别」。共享窗口时请在浏览器弹窗中勾选「分享标签页/窗口音频」。首次启动会加载约 84 MB 的 WASM 运行时与 int8 模型数据（全部本地文件，无外网请求）。

## 离线模型与运行时

仓库已内置可直接运行的英文流式 ASR，无需额外下载：

- **识别模型**：`sherpa-onnx-streaming-zipformer-en-2023-06-26`（int8 量化版，来自 [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) 官方 asr-models 发布包）
  - `encoder.onnx`（70,108,816 B）、`decoder.onnx`（540,688 B）、`joiner.onnx`（259,416 B）、`tokens.txt`（5,550 B），约 70 MB
  - 官方模型包 SHA-256：`639e25b578e9e997131402199419c13a941f8e4e198e2da1ce57dbf5cf401282`
- **WASM 运行时**：官方 sherpa-onnx v2.0.4 WebAssembly ASR 运行时（`sherpa-onnx.js`、`sherpa-onnx.wasm`、`sherpa-onnx-asr.js`），并将上述 int8 模型重打包为 `sherpa-onnx.data`（70,913,968 B），与页面默认配置 `./encoder.onnx`、`./decoder.onnx`、`./joiner.onnx`、`./tokens.txt` 对齐。
  - 端点检测参数在 `sherpa-onnx-asr.js` 中：`rule1MinTrailingSilence: 0.6`、`rule2MinTrailingSilence: 0.4`、`rule3MinUtteranceLength: 10`，决定语音停顿多久后收句；按需可调整。

目录结构：

```text
Video_Player_Eng_subtitles/
├── index.html
├── README.md
├── start.bat                 # Windows 一键启动服务并打开浏览器
├── .gitignore
├── sherpa-onnx/
│   ├── sherpa-onnx.js
│   ├── sherpa-onnx.wasm
│   ├── sherpa-onnx.data      # 内置 int8 模型权重的 Emscripten 数据包
│   └── sherpa-onnx-asr.js    # OnlineRecognizer JS API 封装（含端点参数）
└── models/
    └── sherpa-onnx-streaming-zipformer-en-2023-06-26/
        ├── encoder.onnx
        ├── decoder.onnx
        ├── joiner.onnx
        └── tokens.txt
```

### 验证结果

使用模型包自带的官方测试音频 `0.wav`（16 kHz 单声道，6.63 秒）经完整 WASM 推理链路验证，识别输出与官方 `trans.txt` 完全一致：

```text
AFTER EARLY NIGHTFALL THE YELLOW LAMPS WOULD LIGHT UP HERE AND THERE THE SQUALID QUARTER OF THE BROTHELS
```

> 说明：当前仅内置英文识别模型，界面只显示英文字幕；如需中文翻译，可自行接入翻译模型或 API。
