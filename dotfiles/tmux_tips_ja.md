# tmux 設定メモ（日本語）

`tmux.conf` の現在の設定内容と、追加を検討できる便利機能をまとめたドキュメント。

## 現在の設定内容

- **プレフィックスキー**: `C-q`（`q` を送るには `bind q send-prefix`）
- **マウス操作**: `mouse on` で有効化済み。ホイールでのスクロール・コピーモード対応
- **ペイン分割**:
  - `%` で左右分割、`"` で上下分割（どちらもカレントディレクトリを引き継ぐ）
  - `c` で新規ウィンドウ作成（カレントディレクトリ引き継ぎ）
- **ステータスバー**（画面右下）:
  - CPU使用率・メモリ使用率を常時表示（`tmux-cpu` プラグイン）
  - 日付・曜日・時刻も表示
  - 更新間隔は `status-interval 10`（10秒ごと）
- **導入済みプラグイン**（`tpm` 管理）:
  - `tmux-sensible`: 妥当なデフォルト設定一式（`escape-time 0`、`history-limit` 拡張など）
  - `tmux-cpu`: CPU/メモリ使用率をステータスバーに表示
  - `tmux-yank`: システムクリップボードとの連携コピー

## 追加を検討できる便利機能

### コピー & ナビゲーション
- `setw -g mode-keys vi`
  コピーモードを vi キーバインドにする（`v` で選択開始、`y` でヤンク）。`tmux-yank` と相性が良い。
- vi 風のペイン移動（`prefix + h/j/k/l`）
  矢印キーの代わりにホームポジションのまま移動できる。
- 設定リロード用キーバインド
  ```
  bind r source-file ~/.tmux.conf \; display-message "Reloaded!"
  ```
  毎回パスを打たなくても1キーで設定を再読み込みできる。

### セッションの永続化
現在3つのセッションを運用中なので特に有効。
- `tmux-resurrect` + `tmux-continuum`
  全セッション・ウィンドウ・ペインのレイアウトを自動保存し、再起動やクラッシュ後に復元できる。

### 作業効率
- `bind y setw synchronize-panes`
  複数ペインへの同時入力をトグル。複数サーバーへの同一コマンド実行などに便利。
- `set -g renumber-windows on`
  ウィンドウを閉じたときに番号を自動的に詰める。
- `setw -g monitor-activity on` / `set -g visual-activity on`
  バックグラウンドのウィンドウで何か起きたときにステータスバーで通知（ビルド完了の検知などに便利）。
- `display-popup` を使ったフローティング表示（tmux 3.2 以降、現行バージョン 3.2a で使用可）
  ```
  bind g display-popup -E "lazygit"
  ```
  現在のペインを離れずに `lazygit` や `htop` などをオーバーレイ表示できる。

### ターミナル表示の正しさ
- ```
  set -g default-terminal "tmux-256color"
  set -ga terminal-overrides ",xterm-256color:Tc"
  ```
  Neovim などエディタのトゥルーカラー表示を正しくする。

### 検索性
- `tmux-fzf` プラグイン
  セッション・ウィンドウ・ペインをあいまい検索してジャンプできる。複数セッションを行き来する運用と相性が良い。

## 適用方法

上記のうち適用したいものを `tmux.conf` に追記後、以下のいずれかで反映する。

```sh
tmux source-file ~/.tmux.conf   # 実行中のセッションに反映
```

新規プラグインを追加した場合はさらに `prefix + I`（tpm のインストールキー）または
`~/.tmux/plugins/tpm/bin/install_plugins` でダウンロードが必要。
