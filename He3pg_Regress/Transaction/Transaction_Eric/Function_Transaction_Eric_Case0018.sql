-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试发送方 QE 错误处理，预期失败
CREATE TABLE test_ic_error(a INT, b int);
SELECT gp_inject_fault('interconnect_setup_palloc', 'error', 2);
-- ERROR: function gp_inject_fault(unknown, unknown, integer) does not exist
SELECT * FROM test_ic_error t1, test_ic_error t2 where t1.a=t2.b;
SELECT gp_inject_fault('interconnect_setup_palloc', 'reset', 2);
-- ERROR: function gp_inject_fault(unknown, unknown, integer) does not exist
DROP TABLE test_ic_error;