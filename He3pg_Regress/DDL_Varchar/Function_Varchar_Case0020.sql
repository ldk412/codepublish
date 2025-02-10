-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 查询所有数据，成功
SELECT '' AS four, * FROM VARCHAR_TBL;



-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;