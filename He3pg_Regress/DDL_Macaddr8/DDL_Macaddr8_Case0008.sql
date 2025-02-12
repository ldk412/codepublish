-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例8：查询macaddr8_data表中的数据并按列b和列a排序
-- 用例描述：查询macaddr8_data表中的所有数据，包括列a、列b以及列b的截断值，并按列b和列a的值进行排序。
SELECT a, b, trunc(b) FROM macaddr8_data ORDER BY 2, 1;
-- 预期结果：返回表中的所有数据，按列b的值升序排列，若列b值相同，则按列a的值升序排列

