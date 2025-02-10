-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 创建多列主键表并添加注释，预期成功
CREATE TABLE PKTABLE ( ptest1 int, ptest2 int, ptest3 text, PRIMARY KEY(ptest1, ptest2) );
COMMENT ON TABLE PKTABLE IS '多列主键表注释添加成功';