-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建壳类型 shell，成功
CREATE TYPE shell;

-- 再次创建相同的壳类型 shell，失败
-- 预期失败：类型 "shell" 已经存在
CREATE TYPE shell;
ERROR:  type "shell" already exists

-- 删除壳类型 shell，成功
DROP TYPE shell;

-- 再次删除已经删除的壳类型 shell，失败
-- 预期失败：类型 "shell" 不存在
DROP TYPE shell;
ERROR:  type "shell" does not exist

-- 创建壳类型 myshell，成功（用于 pg_dump 测试）
CREATE TYPE myshell;