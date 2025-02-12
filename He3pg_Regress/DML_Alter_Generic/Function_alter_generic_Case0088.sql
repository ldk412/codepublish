-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中添加函数，预期失败（必须为索引支持函数指定关联的数据类型）
ALTER OPERATOR FAMILY alt_opf16 USING gist ADD FUNCTION 1 btint42cmp(int4, int2);
-- ERROR:  associated data types must be specified for index support function