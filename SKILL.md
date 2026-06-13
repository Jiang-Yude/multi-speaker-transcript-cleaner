---
name: multi-speaker-transcript-cleaner
description: 多講者逐字稿整理技能包 v0.1，本機多講者逐字稿流程，免費公開可用。主線使用 Soniqo speech-swift CLI，在 Apple Silicon Mac 上本機完成轉錄與講者分離，不依賴付費 App、不要求 Hugging Face token、不使用雲端逐分鐘計費服務。觸發詞：多講者逐字稿、講者分離、多人會議錄音、speaker diarization、分講者、Soniqo、speech diarize、逐字稿分講者、音檔分講者、多人訪談整理。
---

# 多講者逐字稿整理技能包 v0.1

目標：讓使用者用免費本機工具產出可整理的多講者逐字稿。

核心路線：

```text
Soniqo-first
不依賴付費逐字稿 App
不要求 Hugging Face token
不使用雲端轉錄計費服務
輸出 Speaker 1 / Speaker 2，而不是保證真名辨識
```

## 適用情境

使用者想處理：

- 兩人或多人會議錄音
- 訪談音檔
- 課程問答錄音
- 語音備忘錄
- 需要分成 `Speaker 1`、`Speaker 2` 的逐字稿

不適用：

- 使用者要求精準聲紋辨識真名
- 使用者不是 Apple Silicon Mac
- macOS 低於 15
- 使用者要求雲端服務或企業 API

## 使用前先講清楚

對使用者說：

- 這套是免費本機流程，不需要買商業轉錄軟體。
- 需要 Apple Silicon Mac，且 macOS 15 以上。
- 第一次使用會下載模型，音檔仍在本機處理。
- 講者分離只保證 `Speaker 1 / Speaker 2` 這種標籤，不保證自動知道人名。
- 重疊講話、錄音很吵、講者聲音很像時，需要後續語意校正。

## 標準流程

1. 檢查環境。
2. 安裝或確認 Soniqo CLI。
3. 先用 30 秒到 1 分鐘測試檔驗證。
4. 跑本機轉錄。
5. 跑本機講者分離。
6. 合併成 Markdown。
7. 做語意校正與多餘 speaker 合併。
8. 輸出原始版與整理版。

## 腳本

腳本都在 `scripts/`。

- `doctor.sh`：檢查 macOS、Apple Silicon、Homebrew、Soniqo CLI、ffmpeg。
- `install-soniqo.sh`：安裝 Soniqo CLI。
- `diarize.sh`：對音檔跑 Soniqo 講者分離，預設用 `sortformer`。

先跑：

```bash
bash scripts/doctor.sh
```

若 Soniqo 未安裝，再跑：

```bash
bash scripts/install-soniqo.sh
```

對目標音檔跑講者分離：

```bash
bash scripts/diarize.sh "/path/to/audio.wav"
```

## 後端選擇規則

預設用 Soniqo：

```bash
speech diarize <file> --engine sortformer --json
```

若目前安裝版本的 CLI 是舊命名，腳本會嘗試 `audio` 指令。

只有 Soniqo 不可用時，才考慮 WhisperX / pyannote。不要把 Python / PyTorch / Hugging Face token 當第一路線。

## 輸出格式

預設 Markdown：

```text
# 逐字稿

## 講者對照

- Speaker 1：待確認
- Speaker 2：待確認

## 逐字稿正文

[00:01:12] Speaker 1：我們先從這個問題開始。
[00:01:18] Speaker 2：我覺得可以。
```

整理版允許語意校正，但必須保留不確定性：

```text
[00:13:44] Speaker 2（講者待確認）：...
```

## 語意校正規則

後處理時可以做：

- 合併明顯多切的 speaker。
- 依上下文修正明顯錯分的短句。
- 依口頭禪、角色責任、問答方向判斷 speaker。

不能做：

- 假裝已辨識真名。
- 把不確定的 speaker 寫成確定。
- 大幅改寫原句意思。

## 參考文件

需要細節時讀：

- `references/backend-selection.md`
- `references/output-and-cleanup-rules.md`
