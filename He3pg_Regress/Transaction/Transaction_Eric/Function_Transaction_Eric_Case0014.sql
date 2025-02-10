-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 清理环境，预期成功
DROP TABLE small_table;

RESET search_path;
DROP SCHEMA ic_udp_test CASCADE;