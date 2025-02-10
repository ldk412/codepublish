-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试初始化计划中的错误处理，预期失败
-- 此部分代码在标准 PostgreSQL 中不适用 注意：这些函数仅在 Greenplum 数据库中有效
CREATE TABLE test_ic_error(a INT, b INT);
-- 这条语句会导致错误：ERROR: function gp_inject_fault(unknown, unknown, integer) does not exist
SELECT gp_inject_fault('interconnect_setup_palloc', 'error', 1); -- ERROR
SELECT * FROM test_ic_error;
DROP TABLE test_ic_error;