-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名聚合函数，成功
ALTER AGGREGATE alt_agg1(int) RENAME TO alt_agg3;  -- OK