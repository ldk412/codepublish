-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 89：在事务中创建聚合函数并回滚
-- 预期：成功（聚合函数创建后回滚，聚合函数不存在）
BEGIN;
CREATE AGGREGATE agg_comm_test (INT) (
    SFUNC = int4pl,
    STYPE = INT
);
ROLLBACK;
-- 预期：失败（聚合函数不存在）
SELECT agg_comm_test(id) FROM comm_test;