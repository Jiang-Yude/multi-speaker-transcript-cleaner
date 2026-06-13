# 後端選擇與授權邊界

## 第一選擇：Soniqo speech-swift

選它作為主線的原因：

- 免費開源，Soniqo speech-swift 本體是 Apache 2.0。
- 本機處理，不走雲端逐分鐘計費。
- 有 Homebrew 安裝路線，適合 Agent 包成安裝流程。
- 有 CLI，可做講者分離。
- 不要求使用者購買商業轉錄 App。
- 不要求使用者先處理 Hugging Face token。

限制：

- 主要面向 Apple Silicon Mac。
- 需要 macOS 15 以上。
- 第一次會下載模型。
- 底層模型權重各自有授權，技能包不打包模型。

## 不把商業轉錄 App 當主線

市面上常見的付費桌面轉錄 App 對個人使用方便，但不適合作為免費公開技能包主線：

- 使用者可能要付費購買。
- 不同使用者版本與 CLI 能力不一定一致。
- Agent 無法保證每個人都有同樣安裝狀態。

若使用者本來就有自己習慣的轉錄 App，可以沿用；若沒有，不要求購買。

## 不把 pyannote.audio 當主線

pyannote.audio 效果很好，但不適合做第一版免費公開技能包主線：

- Python 依賴重。
- PyTorch / transformers / audio 套件容易因環境卡住。
- 常見流程需要 Hugging Face token 或模型授權步驟。
- 一般使用者體驗比 CLI Homebrew 路線重。

保留為 fallback：

```text
Soniqo 不可用，且使用者願意處理 Python 與 token 時，才考慮 pyannote.audio / WhisperX。
```

## Soniqo engine 預設

第一版預設：

```text
sortformer
```

原因：

- 適合「只要 Speaker 1 / Speaker 2」的需求。
- 不需要 speaker embedding。
- 對一般多人會議足夠。

若 sortformer 效果不好，再試：

```text
pyannote
```

注意：這裡的 `pyannote` 指 Soniqo CLI 內建 engine，不是 Python pyannote.audio 套件。
