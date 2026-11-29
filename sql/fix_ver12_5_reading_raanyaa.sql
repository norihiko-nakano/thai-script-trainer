-- Ver12.5: ร้านยา（薬局）の読みを「ローンヤー」から「ラーンヤー」に直す。
-- Supabase SQL Editor で、中身を確認してから実行してください。何度実行しても同じ結果になります。
-- ร้าน（店）＝ラーン なので、ร้านยา も ラーン＋ヤー。

UPDATE public.words SET reading = 'ラーンヤー'
WHERE thai = 'ร้านยา' AND reading IS DISTINCT FROM 'ラーンヤー';

-- 結果の確認：reading が「ラーンヤー」になっていれば成功
SELECT id, thai, reading, japanese, level FROM public.words WHERE thai = 'ร้านยา';
