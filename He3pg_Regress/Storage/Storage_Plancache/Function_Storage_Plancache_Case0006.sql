-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 创建临时视图
CREATE TEMP VIEW pcacheview AS SELECT * FROM pcachetest;
-- 创建准备语句
PREPARE vprep AS SELECT * FROM pcacheview;
EXECUTE vprep;
-- 预期：成功执行，返回视图中的数据
-- 结果：
--         q1        |        q2
-- ------------------+-------------------
--  4567890123456789 | -4567890123456789
--  4567890123456789 |               123
--               123 |               456
--               123 |  4567890123456789
--  4567890123456789 |  4567890123456789
-- (5 rows)
-- 替换视图定义
CREATE OR REPLACE TEMP VIEW pcacheview AS SELECT q1, q2/2 AS q2 FROM pcachetest;
EXECUTE vprep;
-- 预期：成功执行，返回修改后的视图数据
-- 结果：
--         q1        |        q2
-- ------------------+-------------------
--  4567890123456789 | -2283945061728394
--  4567890123456789 |                61
--               123 |               228
--               123 |  2283945061728394
--  4567890123456789 |  2283945061728394
-- (5 rows)