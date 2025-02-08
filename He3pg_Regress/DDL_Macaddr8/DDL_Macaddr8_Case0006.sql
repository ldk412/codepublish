-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例6：查询macaddr8_data表中的数据并按列a排序
-- 用例描述：查询macaddr8_data表中的所有数据，并按列a的值进行排序
SELECT * FROM macaddr8_data ORDER BY 1;
-- 预期结果：返回表中的所有数据，按列a的值升序排列

