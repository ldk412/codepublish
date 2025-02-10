-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 更新表中的数据，成功
UPDATE FLOAT8_TBL
   SET f1 = FLOAT8_TBL.f1 * '-1'
   WHERE FLOAT8_TBL.f1 > '0.0';