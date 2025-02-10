-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;




-- 测试无效的日期构造，预期失败
 SELECT make_date(2013, 2, 30);  --fail
 SELECT make_date(2013, 13, 1);  --fail
 SELECT make_date(2013, 11, -1);  --fail


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;
