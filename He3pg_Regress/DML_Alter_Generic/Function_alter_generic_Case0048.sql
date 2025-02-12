-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名操作族，预期失败，重名
ALTER OPERATOR FAMILY alt_opf1 USING hash RENAME TO alt_opf4;  -- OK