-- Ver12.2: 4級問題（d15「มีสีอื่นไหมคะ」）で使う อื่น を Level 4 として辞書に登録する。
-- Supabase SQL Editor で、中身を確認してから実行してください。何度実行しても同じ結果になります。
-- やり方は sql/setup_ver11_level4_kentei4.sql と同じ：
--   辞書にない → 追加（level = 4）／ レベルなし → level = 4 ／ 読みが空 → 読みを入れる（登録済みの読み・意味は上書きしない）

BEGIN;

-- 1. 辞書にない語を追加
INSERT INTO public.words (thai, japanese, reading, level)
SELECT 'อื่น', 'ほかの、別の', 'ウーン', 4
WHERE NOT EXISTS (SELECT 1 FROM public.words w WHERE w.thai = 'อื่น');

-- 2. レベルなしの既存語を Level 4 に
UPDATE public.words SET level = 4
WHERE thai = 'อื่น' AND (level IS NULL OR level = 0);

-- 3. 読みが空の既存語に読みを入れる
UPDATE public.words SET reading = 'ウーン'
WHERE thai = 'อื่น' AND coalesce(trim(reading), '') = '';

COMMIT;

-- 結果の確認：1行出て、level 列に数字が入っていれば成功
SELECT id, thai, level, reading, japanese FROM public.words WHERE thai = 'อื่น';
