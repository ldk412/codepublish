-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试连接设置失败，预期失败
-- 注意：标准 PostgreSQL 不支持 gp_inject_fault 函数 这个函数仅在 Greenplum 数据库中有效 在标准 PostgreSQL 中，这个函数将导致错误
CREATE TABLE a (i INT, j INT);
INSERT INTO a (SELECT i, i * i FROM generate_series(1, 10) as i);
SELECT gp_inject_fault('interconnect_setup_palloc', 'error', 1);
-- ERROR: function gp_inject_fault(unknown, unknown, integer) does not exist
SELECT * FROM a;
SELECT gp_inject_fault('interconnect_setup_palloc', 'reset', 1);
-- ERROR: function gp_inject_fault(unknown, unknown, integer) does not exist
DROP TABLE a;