# rebuild-lp

ReBUILDプログラムのLP（素のHTML・CSS。スマホ優先）。

- 次の公開先（準備中）：https://rebuild-program.jp/lp/ （全体像）・https://rebuild-program.jp/lp/community/ （学生コミュニティ）
  - サーバーに送るのは `lp/` の中身だけ。サーバー（ロリポップの契約をNeeDSと分けるか）と送り方は、まだ決まっていない
- 今の公開先：https://nakatsukasa111-tech.github.io/rebuild-lp/ （GitHub Pages。ルートの古い写し）。新しいアドレスで開くのを確かめたあと、新しいアドレスへ移るページに切り替える（枝 `cutover/old-address-redirect`）

## 中身

| パス | 内容 |
|---|---|
| `lp/` | **新しい公開先に送る中身はここだけ** |
| `lp/index.html`・`lp/style.css`・`lp/img/` | 全体像のLP。`img/ogp.jpg`（貼ったときの絵 1200×630）、`favicon-*.png`・`apple-touch-icon.png`（タブの小さな印） |
| `lp/community/` | 学生コミュニティのLP |
| `lp/sitemap.xml` | 検索エンジン向けの一覧（公開後、Search Console に https://rebuild-program.jp/lp/sitemap.xml で登録する） |
| ルートの `index.html`・`style.css`・`img/`・`community/`・`robots.txt`・`sitemap.xml` | 今の公開先（GitHub Pages）の写し。切り替えまでそのまま。直さない |

申込み先はすべて公式LINE（UTAGEの入口別リンク。CLAUDE.md の正本フォルダを参照）。

## 直し方
1. 正本（NeeDS_AI 側の `ReBUILDのLP/全体像/` か `学生コミュニティ/`）を直す
2. 正本のフォルダで `python 作り方/公開用に写す.py` を動かす（このリポジトリの `lp/` が作り直される）
3. 画面を開いて確かめ、作業用の枝に記録 → 中務さんの「はい」のあと main に入れる

## 公開先のアドレスが変わったとき（canonical・og:url・og:image）
絶対アドレスは正本側の `作り方/公開用に写す.py` の `BASE = "…"` の1か所。直してもう一度動かす。`lp/sitemap.xml` は手で直す。
