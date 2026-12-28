# 英文视频自定义字幕工具

专为英文学习者设计的本地视频字幕工具，支持实时英文字幕生成、双语字幕自定义样式，可自由控制原生字幕显示，适合观看英文视频、网课、纪录片时进行沉浸式听力练习。

## 项目简介

这是一个纯前端实现的实时字幕播放器 MVP，支持本地视频文件播放和浏览器窗口/屏幕共享，通过本地 ASR 模型实时生成英文字幕。支持英文大字号、中文小字号的自定义双语排版，可一键隐藏原生字幕，帮助英文学习者控制听力难度，兼顾理解效率和学习效果。所有音频识别均在本地浏览器完成，无需上传云端。

## 适用场景

- 🎬 英文影视剧、纪录片观看，自定义字幕大小和显示方式
- 📚 英文网课、演讲、教程的听力练习，可隐藏原生字幕做精听
- 🎧 实时生成英文字幕，支持导出字幕文件用于复盘学习
- 🖥️ 任意桌面窗口/浏览器视频的实时字幕补充

## 核心功能

- 🎬 **双源输入**：支持本地视频文件播放 + 浏览器窗口/屏幕共享捕获
- 🎤 **本地 ASR 识别**：基于 sherpa-onnx WebAssembly 实现端侧语音识别，数据不出本地
- 📝 **双语自定义字幕**：英文在上、中文在下，支持独立字号、颜色、字体、行距配置，可设置英文大、中文小的学习向排版
- 🔘 **原生字幕开关**：支持软字幕一键隐藏，方便进行无字幕听力练习
- 🖼️ **双模式显示**：右侧历史字幕列表 + 视频画面悬浮字幕
- 💾 **字幕导出**：支持导出 SRT 和 JSON 格式字幕文件，方便后续学习复盘
- 🛡️ **环境自检测**：自动检测浏览器安全上下文，提前提示屏幕共享兼容性问题

## 运行环境

- 浏览器：Chrome 94+ / Edge 94+（推荐）
- 协议：必须通过 `http://localhost` 或 `https` 访问（`file://` 协议不支持屏幕共享和 WASM 部分功能）
- 本地服务：Python 3+ 或 Node.js 任一即可，用于启动本地 HTTP 服务

## 快速开始

### 1. 下载项目

```bash
git clone https://github.com/jiangzhiweivee/Video_Player_Eng_subtitles.git
cd Video_Player_Eng_subtitles
```

### 2. ASR 依赖说明

推荐使用 int8 量化版英文流式模型，整套约 70 MB，单文件最大 68 MB，未超出 GitHub 单文件限制，**可直接放入仓库随项目提交，开箱即用**。

> 如果仓库已内置模型和运行时，可跳过本步骤直接启动服务。

1. **下载 sherpa-onnx WebAssembly 运行时**
   - 前往 [sherpa-onnx 官方发布页](https://github.com/k2-fsa/sherpa-onnx/releases) 下载最新的 wasm 版本运行时
   - 解压后将 `sherpa-onnx.js` 和 `sherpa-onnx.wasm` 放入项目 `sherpa-onnx/` 目录
   - WASM 运行时体积约数 MB，可直接提交进仓库
2. **下载英文流式识别模型（推荐 int8 量化版）**
   - 推荐模型：`sherpa-onnx-streaming-zipformer-en-2023-06-26`（int8 版本）
   - 解压后将 int8 版 encoder 文件重命名为 `encoder.onnx`，连同 `decoder.onnx`、`joiner.onnx`、`tokens.txt` 一并放入项目 `models/sherpa-onnx-streaming-zipformer-en-2023-06-26/` 目录
   - 整套模型约 70 MB，可直接提交进 Git 仓库

> 注意：fp32 完整版模型单文件超过 250 MB，超出 GitHub 100 MB 单文件推送限制，如需使用请通过 Git LFS 管理，或本地存放不提交。

最终目录结构：

```text
Video_Player_Eng_subtitles/
├── index.html
├── README.md
├── .gitignore
├── sherpa-onnx/
│   ├── sherpa-onnx.js
│   └── sherpa-onnx.wasm
└── models/
    └── sherpa-onnx-streaming-zipformer-en-2023-06-26/
        ├── encoder.onnx
        ├── decoder.onnx
        ├── joiner.onnx
        └── tokens.txt
```
