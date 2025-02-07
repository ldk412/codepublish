-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 92：在事务中删除聚合函数并回滚
-- 预备：创建聚合函数
CREATE AGGREGATE agg_comm_test (INT) (
    SFUNC = int4pl,
    STYPE = INT
);
-- 预期：成功（聚合函数删除后回滚，聚合函数仍然存在）
BEGIN;
DROP AGGREGATE agg_comm_test (INT);
ROLLBACK;
-- 预期：成功（聚合函数仍然存在）
SELECT agg_comm_test(id) FROM comm_test;