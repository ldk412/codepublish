-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名统计信息，预期失败
ALTER STATISTICS alt_stat3 RENAME TO alt_stat4;    -- failed (not owner)