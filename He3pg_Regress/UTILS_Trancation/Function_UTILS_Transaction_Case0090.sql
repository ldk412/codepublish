-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 90：在只读事务中创建聚合函数
-- 预期：失败（只读事务中不允许创建聚合函数）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE AGGREGATE agg_comm_test (INT) (
    SFUNC = int4pl,
    STYPE = INT
);