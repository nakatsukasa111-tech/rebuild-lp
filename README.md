# rebuild-lp

ReBUILDプログラムのLP（素のHTML・CSS。スマホ優先。GitHub Pages でそのまま出せる形）。

- 公開先（想定）：https://nakatsukasa111-tech.github.io/rebuild-lp/
- 状態：公開の準備まで。まだ GitHub には上げていない

## 中身

| パス | 内容 |
|---|---|
| `index.html` | 全体像のLP |
| `style.css` | 見た目 |
| `img/` | ページで使う画像、`ogp.jpg`（貼ったときの絵 1200×630）、`favicon-*.png`・`apple-touch-icon.png`（タブの小さな印） |
| `community/` | 学生コミュニティ向けのLP（これから足す） |

申込み先はすべて公式LINE：https://line.me/R/ti/p/@296rlocd

## 公開先のアドレスが変わったとき（og:url・og:image）

OGP の絵は絶対アドレスで書く決まりなので、`index.html` の中に公開先のアドレスが入っている。
直すのは1か所：正本側の `作り方/公開用に写す.py` の `BASE = "…"` を新しいアドレスに変えて、もう一度動かす。
（手で直すなら、`index.html` の `https://nakatsukasa111-tech.github.io/rebuild-lp/` をまとめて置き換える。5か所）

## 公開の手順（中務さんの「はい」のあと）

```
cd C:\Users\nakat\Documents\NeeDS_dev\rebuild-lp
git checkout -b main            # 作業用の枝 setup/first-version から本線を作る
gh repo create nakatsukasa111-tech/rebuild-lp --public --source=. --remote=origin --push
git push origin setup/first-version
gh api -X POST repos/nakatsukasa111-tech/rebuild-lp/pages -f "source[branch]=main" -f "source[path]=/"
```

1〜2分後に https://nakatsukasa111-tech.github.io/rebuild-lp/ を iPhone の幅で開き、画像・ボタンを確かめる。
そのあと、LINE のトークにアドレスを貼って、絵と題（OGP）が出るかを見る。

- 無料の GitHub では、Pages を使うにはリポジトリを public（だれでも見られる）にする必要がある。ページだけでなく、このフォルダのファイル（CLAUDE.md・README など）と変更の記録も見えるようになる
- 止めるとき：`gh api -X DELETE repos/nakatsukasa111-tech/rebuild-lp/pages`（ページだけ止まる。リポジトリは残る）

## 検索に出すかどうか

`index.html` に `<meta name="robots" content="noindex">` を入れてある（検索に出さない）。
外すときは、正本の index.html からこの1行を消して写し直す。
