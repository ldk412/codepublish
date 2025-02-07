-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 91：在事务中删除聚合函数并提交
-- 预备：创建聚合函数
CREATE AGGREGATE agg_comm_test (INT) (
    SFUNC = int4pl,
    STYPE = INT
);
-- 预期：成功（聚合函数删除后提交，聚合函数不存在）
BEGIN;
DROP AGGREGATE agg_comm_test (INT);
COMMIT;
-- 预期：失败（聚合函数不存在）
SELECT agg_comm_test(id) FROM comm_test;