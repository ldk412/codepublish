-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名聚合函数，预期失败（名称冲突）
AGGREGATE alt_agg1(int) RENAME TO alt_agg2;  -- failed (name conflict)ALTER