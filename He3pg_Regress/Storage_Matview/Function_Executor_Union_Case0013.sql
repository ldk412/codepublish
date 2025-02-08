-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 测试物化视图的锁行为
SELECT * FROM mvtest_tvvm FOR SHARE; -- 预期失败：物化视图不允许行级锁
-- 错误：
--  ERROR:  cannot lock rows in materialized view "mvtest_tvvm"