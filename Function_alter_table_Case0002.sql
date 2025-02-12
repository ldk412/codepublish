-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 创建表并添加注释
DROP TABLE IF EXISTS attmp;
CREATE TABLE attmp (initial int4);
-- 添加注释到不存在的表，预期失败
-- COMMENT ON TABLE attmp_wrong IS 'table comment';
COMMENT ON TABLE attmp IS 'table comment';
-- 删除表的注释
COMMENT ON TABLE attmp IS NULL;