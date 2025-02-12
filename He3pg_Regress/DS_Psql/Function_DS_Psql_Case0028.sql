-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gdesc 命令（检查命令未执行）
TABLE bububu;  -- fail
-- 预期结果：失败，提示 relation "bububu" does not exist