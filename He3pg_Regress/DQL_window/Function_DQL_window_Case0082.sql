-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例81：修改临时视图，成功

-- SQL语句
CREATE OR REPLACE TEMP VIEW v_window AS
	SELECT i, sum(i) over (order by i groups between 1 preceding and 1 following) as sum_rows FROM generate_series(1, 10) i;

-- 预期结果：执行成功