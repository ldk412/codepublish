-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试包含索引的继承，预期成功
CREATE TABLE inhg (x text, LIKE inhx INCLUDING INDEXES, y text); /* copies indexes */
INSERT INTO inhg VALUES (5, 10);
-- ERROR: duplicate key value violates unique constraint "inhg_pkey"
INSERT INTO inhg VALUES (20, 10); -- should fail