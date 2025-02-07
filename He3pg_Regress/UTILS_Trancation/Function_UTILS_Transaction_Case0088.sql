-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 88：在事务中创建聚合函数并提交
-- 预期：成功（聚合函数创建后提交，聚合函数存在）
BEGIN;
CREATE AGGREGATE agg_comm_test (INT) (
    SFUNC = int4pl,
    STYPE = INT
);
COMMIT;
-- 预期：成功（聚合函数存在）
SELECT agg_comm_test(id) FROM comm_test;