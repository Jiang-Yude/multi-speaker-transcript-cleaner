# multi-speaker-transcript-cleaner

本機多講者逐字稿流程，免費公開可用。

## 一句話定位

用 Soniqo speech-swift CLI 在 Apple Silicon Mac 上做本機講者分離，輸出 `Speaker 1 / Speaker 2` Markdown 逐字稿，不需要付費 App、不需要 Hugging Face token、不走雲端計費。

## 為什麼做這個

市面上多講者逐字稿工具主要有三條路線：付費桌面 App、Python 重依賴套件（pyannote.audio + PyTorch）、雲端 API。這三條路線各有門檻，初次使用者容易卡在安裝或授權。這個技能包選定 Soniqo speech-swift 作為主線，用 Homebrew 一行安裝，本機完成轉錄與分離，降低起步成本。

## 它能做什麼

- 檢查環境（macOS、Apple Silicon、Homebrew、Soniqo、ffmpeg）
- 安裝 Soniqo speech-swift CLI
- 對音檔跑講者分離，輸出 JSON / RTTM
- 引導 Agent 把結果合併成帶時間戳的 Markdown 逐字稿
- 做語意校正：合併多切的 speaker、標示不確定段落

## 它不做什麼

- 不保證辨識真實人名（只輸出 Speaker 1 / Speaker 2）
- 不支援非 Apple Silicon 機器（Intel Mac、Windows、Linux 需要改走 Python 路線）
- 不支援 macOS 14 以下
- 不連接雲端 API
- 不包含模型檔案本身（第一次使用會自動下載）

## 安裝

把技能包放到你的 Agent Skills 目錄：

```bash
# 下載或 clone 這個 repo
git clone https://github.com/Jiang-Yude/multi-speaker-transcript-cleaner.git

# 放到 Agent Skills 標準位置
mkdir -p ~/.claude/skills/
cp -r multi-speaker-transcript-cleaner ~/.claude/skills/
```

然後在 Agent 對話中說「多講者逐字稿」或「幫我分講者」，技能包就會被載入。

## 快速開始

```bash
# 第一步：檢查環境
bash ~/.claude/skills/multi-speaker-transcript-cleaner/scripts/doctor.sh

# 第二步（若尚未安裝 Soniqo）
bash ~/.claude/skills/multi-speaker-transcript-cleaner/scripts/install-soniqo.sh

# 第三步：對你的音檔跑講者分離
bash ~/.claude/skills/multi-speaker-transcript-cleaner/scripts/diarize.sh "/path/to/your/meeting.wav"
```

輸出預設放在當前目錄的 `transcript-output/` 資料夾。

## 跟 AI 辦公室全家桶的關係

這個技能包是 AI 辦公室工作流的其中一個模組，處理「會議音檔整理」這段。上游是錄音收集，下游是逐字稿清理與會議策略分析。

完整 AI 辦公室全家桶：[https://github.com/Jiang-Yude/ai-office-workshop](https://github.com/Jiang-Yude/ai-office-workshop)

## 授權

MIT License，詳見 LICENSE 檔案。

---

## 維護者

江昱德（Jiang Yude）<br>
隱性知識提煉師<br>
AI 知識架構師

[知識官網](https://jiangyude.com/) · [Threads](https://www.threads.com/@jiang_yude_coach)
