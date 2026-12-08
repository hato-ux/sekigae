# 席替え

クラスの席替えアプリ（ホーム画面アプリ）。名簿を貼り付けてボタン一つでランダムに席を決める。
前の席にする人・離す組み合わせ・男女交互・前回の隣を避ける・席の固定/空席・順番に発表・履歴・印刷。

データは端末に保存。「同期」タブで同期コードを作ると、同じコードの端末どうし（iPad・スマホ・PC）で共有できる。
同期先は体調管理アプリと同じSupabaseプロジェクト（athelete-tracker）。ログインなし。

## 公開手順
1. Supabase の SQL Editor で `setup.sql` を1回実行
2. このフォルダの中身を GitHub リポジトリ（例：hato-ux/sekigae）にアップロード
3. Settings → Pages → Branch: main / root で公開
4. iPad・スマホで開き「ホーム画面に追加」

## ファイル
- index.html … アプリ本体
- manifest.webmanifest / sw.js / icon-*.png … ホーム画面アプリ用
- setup.sql … 同期用テーブルと関数（sekigae_store, sekigae_pull, sekigae_push）
