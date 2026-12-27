# rebuild-lp

ReBUILDプログラムのLP（素のHTML・CSS。スマホ優先）。

- 次の公開先（準備中）：https://rebuild-program.jp/lp/ （全体像）・https://rebuild-program.jp/lp/community/ （学生コミュニティ）
  - サーバーはエックスサーバー（サーバーID rebuildprog。NeeDSのロリポップとは別の契約）。ロリポップには送らない
  - サーバーに送るのは `lp/` の中身だけ。main に入ると自動で送られる（下の「自動で送る仕組み」）
- 今の公開先：https://nakatsukasa111-tech.github.io/rebuild-lp/ （GitHub Pages。ルートの古い写し）。新しいアドレスで開くのを確かめたあと、新しいアドレスへ移るページに切り替える（枝 `cutover/old-address-redirect`）

## 中身

| パス | 内容 |
|---|---|
| `lp/` | **新しい公開先に送る中身はここだけ** |
| `lp/index.html`・`lp/style.css`・`lp/img/` | 全体像のLP。`img/ogp.jpg`（貼ったときの絵 1200×630）、`favicon-*.png`・`apple-touch-icon.png`（タブの小さな印） |
| `lp/community/` | 学生コミュニティのLP |
| `lp/sitemap.xml` | 検索エンジン向けの一覧（公開後、Search Console に https://rebuild-program.jp/lp/sitemap.xml で登録する） |
| `lp/.htaccess` | 自動で送る仕組みの記録ファイルを、外から読めなくする設定（消さない） |
| `.github/workflows/deploy-xserver.yml` | 自動で送る仕組み（下） |
| ルートの `index.html`・`style.css`・`img/`・`community/`・`robots.txt`・`sitemap.xml` | 今の公開先（GitHub Pages）の写し。切り替えまでそのまま。直さない |

申込み先はすべて公式LINE（UTAGEの入口別リンク。CLAUDE.md の正本フォルダを参照）。

## 直し方
1. 正本（NeeDS_AI 側の `ReBUILDのLP/全体像/` か `学生コミュニティ/`）を直す
2. 正本のフォルダで `python 作り方/公開用に写す.py` を動かす（このリポジトリの `lp/` が作り直される）
3. 画面を開いて確かめ、作業用の枝に記録 → 中務さんの「はい」のあと main に入れる（入れると自動で送られる）

## 公開先のアドレスが変わったとき（canonical・og:url・og:image）
絶対アドレスは正本側の `作り方/公開用に写す.py` の `BASE = "…"` の1か所。直してもう一度動かす。`lp/sitemap.xml` は手で直す。

## 自動で送る仕組み（エックスサーバー）

main に `lp/` の変更が入ると、GitHub が `lp/` の中身だけを、エックスサーバーの rebuild-program.jp の `public_html/lp` に送ります（FTPS＝暗号化したFTP）。

- つなぐのは「サブFTPアカウント」。このアカウントは `public_html/lp` の中しか見えないように作るので、WordPress など lp の外には届きません
- 念のため、つないだ先に WordPress のファイル（wp-config.php など）が見えたら、何も送らずに止まります
- CLAUDE.md・README・作り方などの社内用のファイルは送りません
- 鍵（Secrets）がまだ入っていないときは、何もせずに終わります
- 手で動かすとき：GitHub の「Actions」→「エックスサーバーへ送る」→「Run workflow」。最初は「ためし」にチェックが入っていて、送らずに「何が変わるか」だけを見せます

### 中務さんにお願いする準備（最初の1回だけ）

#### 1. サブFTPアカウントを作る（エックスサーバー）
1. サーバーパネルを開く →「FTP」の「サブFTPアカウント設定」（新しい画面では「FTPアカウント設定」）
2. 対象ドメインで **rebuild-program.jp** を選ぶ →「サブFTPアカウント追加」（新しい画面では「FTPアカウントを追加」）
3. 次のように入れて「追加する」
   - FTPアカウント名：分かりやすい名前（例 `lpdeploy`）。ログインするときの名前は `lpdeploy@rebuild-program.jp` の形になる
   - 接続先ディレクトリ：rebuild-program.jp の **`public_html/lp`**（欄の頭に `/rebuild-program.jp/` などが出ている場合は、その続きに `public_html/lp`。全部書く欄なら `/home/rebuildprog/rebuild-program.jp/public_html/lp`）。**`public_html` だけにしない**（WordPress の場所になってしまう。そのときは仕組みが止まります）
   - パスワード：中務さんが決める（AI社員には教えない。下の3で GitHub に直接入れる）
   - FTP容量：そのままでよい

**「ディレクトリがない」と言われて作れないとき**：サーバーパネルの「ファイルマネージャ」を開き、`rebuild-program.jp` → `public_html` の中に、`lp` という名前のフォルダを新しく作ってから、もう一度 1 からやる。ほかのファイルやフォルダは触らない。

#### 2. FTPサーバー名を見る
サーバーパネルの「サーバー情報」（または「FTPアカウント設定」の「FTPソフト設定」のタブ）にある **FTPホスト名**。`sv○○○○.xserver.jp` の形。`rebuild-program.jp` ではなく、この `sv○○○○.xserver.jp` を使う（暗号化の証明書がこちらの名前で出ているため。ドメインの切り替え中でもつながる）。

#### 3. GitHub に鍵を入れる（PowerShell で1行ずつ）
1行打つごとに値を聞かれるので、貼って Enter。打った値は画面に出ません。
```powershell
gh secret set FTP_SERVER -R nakatsukasa111-tech/rebuild-lp
gh secret set FTP_USERNAME -R nakatsukasa111-tech/rebuild-lp
gh secret set FTP_PASSWORD -R nakatsukasa111-tech/rebuild-lp
```
- FTP_SERVER：2の `sv○○○○.xserver.jp`
- FTP_USERNAME：1の `lpdeploy@rebuild-program.jp`（決めた名前＠rebuild-program.jp）
- FTP_PASSWORD：1で決めたパスワード

入ったかどうかは `gh secret list -R nakatsukasa111-tech/rebuild-lp`（名前だけ出て、値は出ません）。

### 気をつけること
- サブFTPアカウントの接続先ディレクトリ（`public_html/lp`）と、仕組みの送り先（`server-dir: ./`＝つないだ最初の場所）はセット。どちらかを変えるときは、必ずもう片方も見直す
- WordPress に「lp」という名前の固定ページや投稿を作らない（アドレスがぶつかる）
- 消すのは「前回この仕組みが lp に送ったファイルのうち、`lp/` からなくなったもの」だけ。サーバーの lp に手で置いたファイルは消しません
