# ReBUILDプログラムのLP（rebuild-lp）｜プログラム側

## 案件のルール（Googleドライブの正本）
@G:/マイドライブ/NeeDS_AI/2_外部展開/ReBUILD集客プラン/ReBUILDのLP/CLAUDE.md

## 目的
ReBUILDを知らない人・調べに来た人が、このページで全体を分かり、公式LINE「ReBUILDプログラム【公式】」に登録する。

## 完了の形
中務さんが、Instagramや公式LINE・名刺からこのページのリンクを渡すだけで、ReBUILDの説明をし直さなくてよくなる。

## やらないこと
- 中務さんの「はい」なしの公開・本番化（main への反映、GitHub Pages、リポジトリの公開範囲の変更）
- このフォルダの中で言葉や絵を直すこと（正本を直して写し直す。下の「直し方」）
- 料金・人数を載せること（今は認知を広げる段階。載せると決まったら正本から）
- 公式LINE・UTAGEの設定変更

## 正本と、このフォルダの関係
- 言葉・絵・見た目の正本は NeeDS_AI 側の `2_外部展開/ReBUILD集客プラン/ReBUILDのLP/全体像/` と `学生コミュニティ/`（index.html・style.css・img/）
- このリポジトリの `lp/` は「公開用の写し」。正本から社内メモ（コメント）を外し、使っている画像だけを入れ、OGP（LINEやInstagramで貼ったときの絵と題）と favicon（タブの小さな印）を足したもの

## 直し方
1. 正本（NeeDS_AI 側）を直す
2. 正本のフォルダで `python 作り方/公開用に写す.py` を動かす（このリポジトリの `lp/` が作り直される）
3. 画面を開いて確かめ、作業用の枝に記録する。main に入れるのは中務さんの「はい」のあと

## 置き方（2026-12-27 から。新しい公開先へ移す準備中）
- 新しい公開先は rebuild-program.jp。`lp/` の中身を、サーバーの rebuild-program.jp の公開フォルダの中の `lp/` に置く
  - `lp/` → https://rebuild-program.jp/lp/ （全体像）
  - `lp/community/` → https://rebuild-program.jp/lp/community/ （学生コミュニティ）
- ほかのページも `lp/` の中にフォルダで足す
- サーバーはエックスサーバー（サーバーID rebuildprog。2026-12-27、NeeDSのサイトと鍵を分けるため新しく契約）。ロリポップには送らない。NeeDSの会社サイト（nds-training.jp など）と WordPress のファイルには絶対に触れない
- 送り方：main に `lp/` の変更が入ると、`.github/workflows/deploy-xserver.yml` が `lp/` の中身だけを FTPS で送る。つなぐのは public_html/lp しか見えない「サブFTPアカウント」で、送り先は `./`（そのアカウントの最初の場所）に固定。この2つはセットで、片方だけ変えない
  - `dangerous-clean-slate` は使わない。つないだ先に WordPress のファイルが見えたら止まる確かめを外さない
  - 鍵は GitHub Secrets（FTP_SERVER・FTP_USERNAME・FTP_PASSWORD）。値を聞かない・書かない。登録は中務さん（手順は README）
  - `lp/.htaccess` は送った記録ファイルを外から読めなくするもの。消さない
  - CLAUDE.md・README・作り方などの社内用は `lp/` に入れない（入っても送らない設定にしてある）
- ルートの `index.html`・`community/` などは、今の公開先（GitHub Pages）の写し。新しいアドレスで開くのを確かめたあと、移動ページに切り替える（枝 `cutover/old-address-redirect`）。それまで直さない・消さない
- WordPress に「lp」という名前の固定ページや投稿を作らない（同じアドレスがぶつかる）

## 公開前に必ず確かめること
- 公式LINEのリンクがすべて https://line.me/R/ti/p/@296rlocd （または中務さんがOKした入口別のリンク）になっている
- 画像が全部出る。幅390px・360pxのスマホで崩れない
- `noindex`（検索に出さない印）を入れたままにするか外すか、中務さんに確かめた
- canonical・og:url・og:image のアドレスが、実際の公開先（https://rebuild-program.jp/lp/…）と合っている（README）
- 真（checker）の点検を通っている

## 最低限の共通ルール（iPhone・クラウドから開いたときのため）
パソコンで開いたときは、NeeDS_dev の CLAUDE.md から読み込まれる「開発ルール.md」に従う。
Googleドライブが読めないとき（iPhone・クラウド）は、次を必ず守る。
- 環境変数 CLAUDE_CODE_REMOTE が true のときは、外出先からの作業。記録のメッセージの頭に [mobile] を付ける
- 外出先でしてよいのは、文言・数字・リンク・色などの小さな修正だけ。画面の作り替え、データの形の変更、新しい機能、公開範囲の変更はしない
- 作業用の枝で作業し、main に入れるのは中務さんの「はい」をもらってから
- 削除・公開・お金や契約が発生することは、必ず中務さんに確認する
- パスワードや実際のお客様・社員さんのデータを GitHub に送らない
- 日本語は自然でやわらかく。AIっぽい言い回しや直訳調にしない
- 作業後は「何が問題で、何をどうしたか」を短く報告する
