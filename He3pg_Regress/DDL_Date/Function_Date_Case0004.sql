-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 测试日期范围的下限，成功
SELECT date '4714-11-24 BC';

