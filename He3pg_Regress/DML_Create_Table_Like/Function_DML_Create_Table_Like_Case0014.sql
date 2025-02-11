-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试多重主键，预期失败：multiple primary keys for table "inhg" are not allowed
CREATE TABLE inhg (x text, LIKE inhx INCLUDING INDEXES, PRIMARY KEY(x));