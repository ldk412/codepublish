-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 预期成功: 创建表并添加注释
CREATE TABLE PKTABLE ( ptest1 int PRIMARY KEY, ptest2 text );
COMMENT ON TABLE PKTABLE IS '主表注释添加成功';