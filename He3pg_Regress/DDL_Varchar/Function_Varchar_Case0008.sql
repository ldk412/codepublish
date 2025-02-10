-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;





-- 查询所有数据，成功
SELECT '' AS seven, * FROM VARCHAR_TBL;