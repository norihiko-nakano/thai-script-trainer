-- Ver12.6: 4級問題の新しい問題で使う単語を Level 4 として辞書に登録する。
-- Supabase SQL Editor で、中身を確認してから実行してください。何度実行しても同じ結果になります。
--   辞書にない → 追加（level = 4）／ レベルなし → level = 4 ／ 読みが空 → 読みを入れる（登録済みの読み・意味は上書きしない）

BEGIN;

DROP TABLE IF EXISTS v126_level4;
CREATE TEMP TABLE v126_level4 (thai text PRIMARY KEY, reading text NOT NULL, japanese text NOT NULL);
INSERT INTO v126_level4 (thai, reading, japanese) VALUES
('คัน', 'カン', '〜台（車の類別詞）'),
('ออกจาก', 'オークチャーク', '〜から出る'),
('ปวดหัว', 'プアットフア', '頭が痛い'),
('วันเกิด', 'ワングート', '誕生日'),
('เดือน', 'ドゥアン', '月'),
('ธันวาคม', 'タンワーコム', '12月'),
('ใบ', 'バイ', '〜個、〜枚（かばん・券などの類別詞）'),
('กี่', 'キー', 'いくつの、何〜'),
('ฮัลโหล', 'ハンロー', 'もしもし'),
('ขอสาย', 'コーサーイ', '（電話で）〜さんをお願いします'),
('กรุณา', 'カルナー', 'どうか〜してください'),
('ข้าวผัด', 'カーオパット', 'チャーハン'),
('อาหารไทย', 'アーハーンタイ', 'タイ料理'),
('ทำอาหาร', 'タムアーハーン', '料理をする'),
('ได้ไหม', 'ダイマイ', '〜できますか、〜してもいいですか');

-- 1. 辞書にない語を追加
INSERT INTO public.words (thai, japanese, reading, level)
SELECT v.thai, v.japanese, v.reading, 4 FROM v126_level4 v
WHERE NOT EXISTS (SELECT 1 FROM public.words w WHERE w.thai = v.thai);

-- 2. レベルなしの既存語を Level 4 に
UPDATE public.words w SET level = 4 FROM v126_level4 v
WHERE w.thai = v.thai AND (w.level IS NULL OR w.level = 0);

-- 3. 読みが空の既存語に読みを入れる
UPDATE public.words w SET reading = v.reading FROM v126_level4 v
WHERE w.thai = v.thai AND coalesce(trim(w.reading), '') = '';

COMMIT;

-- 結果の確認：15語が出て、level 列に数字が入っていれば成功
SELECT w.id, w.thai, w.level, w.reading, w.japanese FROM public.words w JOIN v126_level4 v ON v.thai = w.thai ORDER BY w.thai;
