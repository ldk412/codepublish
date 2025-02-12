-- @testpoint: Regress, Function, DDL_Int8
-- @owner: zhangwenlin 
-- 生成序列，成功
SELECT * FROM generate_series('+4567890123456789'::int8, '+4567890123456799'::int8);

SELECT * FROM generate_series('+4567890123456789'::int8, '+4567890123456799'::int8, 2);