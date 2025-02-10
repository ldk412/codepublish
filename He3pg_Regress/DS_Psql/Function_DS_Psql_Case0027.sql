-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gdesc 命令（创建表失败）
CREATE TABLE bububu(a int) \gdesc
-- 预期结果：失败，提示 The command has no result, or the result has no columns.