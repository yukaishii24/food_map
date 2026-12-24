### users テーブル

| Column             | Type   | Options                   |
| ------------------ | ------ | ------------------------- |
| nickname           | string | null: false               |
| email              | string | null: false, unique: true |
| encrypted_password | string | null: false               |
| last_name_kana     | string | null: false               |
| first_name_kana    | string | null: false               |

#### Association
- has_many :reviews
- has_many :comments

---

### restaurants テーブル

| Column          | Type     | Options                   |
| --------------- | -------- | ------------------------- |
| google_place_id | string   | null: false, unique: true |
| name            | string   | null: false               |
| address         | string   | null: false               |
| latitude        | decimal  | precision: 10, scale: 8   |
| longitude       | decimal  | precision: 11, scale: 8   |
| cached_at       | datetime |                           |

#### Association
- has_many :reviews

---

### reviews テーブル

| Column       | Type       | Options                        |
| ------------ | ---------- | ------------------------------ |
| user         | references | null: false, foreign_key: true |
| restaurant   | references | null: false, foreign_key: true |
| title        | string     | null: false                    |
| body         | text       | null: false                    |
| rating       | integer    | null: false                    |
| visited_date | date       | null: false                    |
| category_id  | integer    | null: false                    |
| purpose_id   | integer    | null: false                    |

#### Association
- belongs_to :user
- belongs_to :restaurant
- has_many :comments

---

### comments テーブル

| Column  | Type       | Options                        |
| ------- | ---------- | ------------------------------ |
| user    | references | null: false, foreign_key: true |
| review  | references | null: false, foreign_key: true |
| body    | text       | null: false                    |

#### Association
- belongs_to :user
- belongs_to :review