-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试包含默认值和约束的继承，预期成功
CREATE TABLE inhf (LIKE inhx INCLUDING DEFAULTS INCLUDING CONSTRAINTS);
INSERT INTO inhf DEFAULT VALUES;
SELECT * FROM inhf; /* Single entry with value 'text' */