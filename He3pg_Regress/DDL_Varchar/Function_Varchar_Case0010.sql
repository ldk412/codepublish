-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;





-- 查询等于指定值的数据，成功
SELECT '' AS one, c.*
   FROM VARCHAR_TBL c
   WHERE c.f1 = 'a';