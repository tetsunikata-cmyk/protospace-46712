# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
# ProtoSpace README用スキーマ定義まとめ

## ER図
![ER図](docs/ER.png)

---

##  テーブル構成

### users テーブル
| カラム名            | 型      | 制約                            | 説明                     |
|----------------------|---------|---------------------------------|--------------------------|
| email                | string  | null: false, unique: true       | メールアドレス（ログインID） |
| encrypted_password    | string  | null: false                     | Deviseで暗号化されたパスワード |
| name                 | string  | null: false                     | ユーザー名               |
| profile              | text    | null: false                     | 自己紹介文               |
| occupation           | text    | null: false                     | 職業                     |
| position             | text    | null: false                     | 役職                     |
| created_at           | datetime |                                 |                          |
| updated_at           | datetime |                                 |                          |

**Index**
- `index_users_on_email (email) UNIQUE`

---

### prototypes テーブル
| カラム名     | 型       | 制約                             | 説明                         |
|---------------|----------|----------------------------------|------------------------------|
| title         | string   | null: false                      | プロトタイプ名               |
| catch_copy    | text     | null: false                      | キャッチコピー               |
| concept       | text     | null: false                      | コンセプト説明               |
| user          | references | null: false, foreign_key: true  | 投稿者（users.idへの外部キー） |
| created_at    | datetime |                                  |                              |
| updated_at    | datetime |                                  |                              |

**備考**
- 画像（image）はActiveStorageで実装するためテーブルには含まれません。

---

### comments テーブル
| カラム名     | 型         | 制約                             | 説明               |
|---------------|------------|----------------------------------|--------------------|
| content       | text       | null: false                      | コメント本文       |
| prototype     | references | null: false, foreign_key: true   | 対象プロトタイプ   |
| user          | references | null: false, foreign_key: true   | コメント投稿者     |
| created_at    | datetime   |                                  |                    |
| updated_at    | datetime   |                                  |                    |

---

##  アソシエーション

| モデル     | アソシエーション                                  | 説明                         |
|-------------|--------------------------------------------------|------------------------------|
| User        | `has_many :prototypes`                           | 自分の投稿したプロトタイプ   |
| User        | `has_many :comments`                             | 自分が書いたコメント         |
| Prototype   | `belongs_to :user`                               | 投稿者                       |
| Prototype   | `has_many :comments, dependent: :destroy`        | そのプロトタイプへのコメント |
| Comment     | `belongs_to :user`                               | コメントの投稿者             |
| Comment     | `belongs_to :prototype`                          | コメント対象プロトタイプ     |

---

##  バリデーション方針（例）

| モデル     | バリデーション内容                                              |
|-------------|----------------------------------------------------------------|
| User        | email: presence + uniqueness<br>name/profile/occupation/position: presence |
| Prototype   | title, catch_copy, concept, user: presence                      |
| Comment     | content, user, prototype: presence                              |

---

##  インデックス・外部キー

- `users.email` → unique index  
- `prototypes.user_id` → foreign key  
- `comments.user_id`, `comments.prototype_id` → foreign keys  

---

##  ER関係まとめ図