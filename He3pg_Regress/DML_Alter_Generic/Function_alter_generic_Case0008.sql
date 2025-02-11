-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名函数，预期失败（名称冲突）
ALTER FUNCTION alt_func1(int) RENAME TO alt_func2;  -- failed (name conflict)