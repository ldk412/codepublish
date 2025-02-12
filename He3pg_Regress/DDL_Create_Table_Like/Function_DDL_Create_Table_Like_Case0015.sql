-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试包含多个唯一索引，预期成功
CREATE TABLE inhz (xx text DEFAULT 'text', yy int UNIQUE);
CREATE UNIQUE INDEX inhz_xx_idx ON inhz (xx) WHERE xx <> 'test';
CREATE TABLE inhg (x text UNIQUE, LIKE inhz INCLUDING INDEXES);
INSERT INTO inhg (xx, yy, x) VALUES ('test', 5, 10);
INSERT INTO inhg (xx, yy, x) VALUES ('test', 10, 15);

--ERROR: duplicate key value violates unique constraint "inhg_x_key"
INSERT INTO inhg (xx, yy, x) VALUES ('foo', 10, 15); -- should fail