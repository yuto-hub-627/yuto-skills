# yuto-skills

中西悠仁（yuto-hub-627）が使う Claude Code のスキルの置き場（プラグインのマーケットプレイス）。
**どのスキルをどこで使っているかは、このファイルだけ見れば分かる**ようにしている。

- 外の人が作ったスキルは、**中身を確かめた版（コミットの sha）に固定して指すだけ**で、写していない（ライセンスはそれぞれの元のリポジトリのまま）
- 写したのは、形を変えたものだけ（`plugins/` の3つ。元の LICENSE を同じフォルダに置いている）
- 入れる前は必ず knowledge の `/skill-check`（SkillSpector でのセキュリティチェック＋トークンの見積もり）を通す

## セット（作業ごとに読み込むまとまり）

スキルは「名前と説明」が**毎回の会話で読まれる**ので、全体には入れず、作業するリポジトリでそのセットだけを読み込む。

| セット | プラグイン | 毎回の会話で読まれる分（実測） | 使う所 |
|---|---|---|---|
| **LP・Web サイト** | lp-type・lp-og-image・lp-google-fonts・lp-canvas-design＋frontend-design・impeccable・gsap-skills（外のマーケットプレイス） | 約2,100（うち gsap-skills 約1,140・impeccable 約360・frontend-design 約80） | works・shop-sites など LP を作るリポジトリ |
| **動画** | video-remotion・video-ffmpeg | 約720 | 動画を作るリポジトリ |
| **Blender・3D** | blender-skills・blender-threejs | 約7,800（重い） | Blender の作業フォルダ（Dell の `claude-local\blender`）・3D のリポジトリ |
| **ロゴ・ブランド** | brand-logo・brand-building | 約3,200 | ブランドを作るとき |

## 読み込み方（作業するリポジトリに hook を1つ置く）

リポジトリの `.claude/settings.json` にプラグインを書くだけでは、**クラウドの会話では入らない**（公式の説明。2026-12-05 確認）。
そこで、会話が始まるたびに動く SessionStart hook で、セットのプラグインをそのリポジトリに入れる。セットの中身はこのリポジトリの `sets/<セット名>.txt` だけで管理する。

作業するリポジトリの `.claude/settings.json`（例：LP のセット。複数なら `use-set.sh lp video` のように並べる）：

```json
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "claude plugin marketplace add yuto-hub-627/yuto-skills >/dev/null 2>&1; claude plugin marketplace update yuto-skills >/dev/null 2>&1; bash ~/.claude/plugins/marketplaces/yuto-skills/bin/use-set.sh lp",
            "timeout": 180
          }
        ]
      }
    ]
  }
}
```

- 入れたスキルは、その会話の中からすぐ使える（2026-12-05 試して確認）
- 入ったかは `claude plugin list` で見る

## プラグインの一覧

| プラグイン | 中身 | 元（固定した版） | ライセンス | 毎回 | 呼んだとき |
|---|---|---|---|---|---|
| lp-type | タイポグラフィの判断。案内役 `type` だけをスキルにし、ほか20個は資料として読ませる形に直した | [jpoindexter/typography-skills](https://github.com/jpoindexter/typography-skills) 615006a（`plugins/type` に写した） | MIT | 約150 | 約4,100＋資料 |
| lp-og-image | サイトに合わせた OGP 画像とメタタグ | [stevysmith/og-image-skill](https://github.com/stevysmith/og-image-skill) 7314a1e | 元のまま | 約80 | 約1,600 |
| lp-google-fonts | Google Fonts から書体・組み合わせを選んで CSS を作る | [sliday/google-fonts-skill](https://github.com/sliday/google-fonts-skill) f86afc0 | MIT | 約190 | 約1,500 |
| lp-canvas-design | ポスター・SNS 画像などの静止画 | [anthropics/skills](https://github.com/anthropics/skills) c82f95b の canvas-design だけ（`plugins/canvas-design` に写した） | Apache-2.0 | 約100 | 約2,900 |
| video-remotion | Remotion（React で動画を作る）の公式スキル14個 | [remotion-dev/skills](https://github.com/remotion-dev/skills) 10b5cd0 | 元のまま | 約510 | 1個 約900 |
| video-ffmpeg | 手元の FFmpeg でカット・字幕・無音削除・縦動画 | [kajisho5/ffmpeg-skill](https://github.com/kajisho5/ffmpeg-skill) plugin ブランチ 6cbd5a9 | 元のまま | 約200 | 約4,000 |
| blender-skills | Claude から Blender を動かすスキル94個 | [arjun988/blender-skills](https://github.com/arjun988/blender-skills) 904f095 | MIT | **約6,300** | ― |
| blender-threejs | Three.js・React Three Fiber のスキル13個 | [CloudAI-X/threejs-skills](https://github.com/CloudAI-X/threejs-skills) 0e18186 | MIT | 約1,540 | 1個 約6,000 |
| brand-logo | SVG のロゴ作りからブランドガイドまで | [kaankiziltug/logo-design-skill](https://github.com/kaankiziltug/logo-design-skill) e9eaddc | MIT | 約360 | 約4,200 |
| brand-building | ブランド戦略・アイデンティティ・言葉づかい（29個のうちブランドの16個だけ） | [arnabbagxd/Brand-building-skills](https://github.com/arnabbagxd/Brand-building-skills) 4a0a8b5（`plugins/brand-building` に写した） | MIT | 約2,840 | 1個 約1,800 |

「毎回」は `claude plugin details` の実測（2026-12-05）。SkillSpector の結果は knowledge の `.claude/skills/skill-check/checked.md`。

## スキルを足す・版を上げる手順

1. knowledge で `/skill-check <URL>` をする（危険度が高いものは本人が決める）
2. `.claude-plugin/marketplace.json` に1件足す。**`sha` で版を固定する**（`ref` だけにしない）
3. `claude plugin validate .` が通るのを確かめ、試しのフォルダで `claude plugin install <名前>@yuto-skills --scope project` → `claude plugin details` で毎回の分を測る
4. このファイルの一覧とセットの表を直して push
5. 版を上げるときも 1 から（新しい版をもう一度調べてから `sha` を変える）

## 変更履歴

- 2026-12-05 セットの中身を sets/ に移し、SessionStart hook から use-set.sh で入れる形にした
- 2026-12-05 作成（LP・動画・Blender・ブランドの4セット、10プラグイン）
