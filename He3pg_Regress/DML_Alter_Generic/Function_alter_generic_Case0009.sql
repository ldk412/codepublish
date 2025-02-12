-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名函数，成功
ALTER FUNCTION alt_func1(int) RENAME TO alt_func3;  -- OK