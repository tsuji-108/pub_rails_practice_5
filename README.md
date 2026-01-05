# pub_rails_practice_5

## TODO

- [x] 認証（JWT）の導入
- [x] TODO 機能の実装
  - [x] TODO 機能そのものの実装
  - [x] TODO への CRUD に認証を設定する
- [ ] ~~Google App Engine でのデプロイ~~
  - **Google App Engine へのデプロイはうまくいかず。**

## コマンド

| コマンド       | 内容                   |
| -------------- | ---------------------- |
| rails s        | ローカルサーバー起動   |
| rails routes   | URL 一覧を表示         |
| rails db:reset | データベースをリセット |

### curl コマンド

#### User

- サインアップ（新規ユーザー登録）: `curl -X POST http://127.0.0.1:3000/api/signup -H "Content-Type: application/json" -d '{"user": {"email": "user1@example.com", "password": "password", "password_confirmation": "password"}}'`
- サインイン: `curl -X POST http://127.0.0.1:3000/api/signin -H "Content-Type: application/json" -d '{"email": "user1@example.com", "password": "password"}'`

#### TODO

- TODO 一覧: `curl -H "Authorization: Bearer {token}" http://127.0.0.1:3000/api/todos`
- TODO 詳細: `curl -H "Authorization: Bearer {token}" http://127.0.0.1:3000/api/todos/{id}`
- TODO 新規作成: `curl -X POST -H "Content-Type: application/json" -H "Authorization: Bearer {token}" -d '{"user_id":"new user_id", "title":"new title", "completed":false}' http://127.0.0.1:3000/api/todos`
- TODO 更新: `curl -X PUT -H "Content-Type: application/json" -H "Authorization: Bearer {token}" -d '{"user_id":"update user_id", "title":"update title", "completed":true}' http://127.0.0.1:3000/api/todos/{id}`
- TODO 削除: `curl -X DELETE -H "Authorization: Bearer {token}" http://127.0.0.1:3000/api/todos/{id}`

## リンク

- Rails
  - [Rails による API 専用アプリケーション](https://railsguides.jp/api_app.html)
- Railx x JWT
  - [Rails8 API モードで JWT 認証をやってみた](https://zenn.dev/forge422/articles/c24fc1674f8076)
