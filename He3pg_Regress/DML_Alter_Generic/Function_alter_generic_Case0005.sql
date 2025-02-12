-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名函数，预期失败（不是聚合函数）
ALTER AGGREGATE alt_func1(int) RENAME TO alt_func3;  -- failed (not aggregate)