-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 测试依赖关系的级联删除
BEGIN;
DROP TABLE mvtest_t CASCADE;
-- 预期：成功执行，级联删除所有依赖对象
-- 提示：
--  NOTICE:  drop cascades to 9 other objects
--  DETAIL:  drop cascades to view mvtest_tv
--  drop cascades to view mvtest_tvv
--  drop cascades to materialized view mvtest_tvvm
--  drop cascades to view mvtest_tvvmv
--  drop cascades to materialized view mvtest_bb
--  drop cascades to materialized view mvtest_mvschema.mvtest_tvm
--  drop cascades to materialized view mvtest_tvmm
--  drop cascades to materialized view mvtest_tm
--  drop cascades to materialized view mvtest_tmm
ROLLBACK;
-- 预期：回滚事务，所有对象恢复