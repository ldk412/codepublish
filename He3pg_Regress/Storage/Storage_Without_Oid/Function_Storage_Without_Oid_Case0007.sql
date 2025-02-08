-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 创建表并插入数据（CREATE TABLE AS），预期成功
DROP TABLE IF EXISTS create_table_test;
CREATE TABLE create_table_test (
                                   a INT,
                                   b INT
);
-- COPY create_table_test FROM stdin;  -- 从标准输入复制数据
-- 示例插入数据
INSERT INTO create_table_test VALUES (1, 2), (3, 4);
CREATE TABLE create_table_test2 AS
SELECT a + b AS c1, a - b AS c2 FROM create_table_test;
SELECT count(*) FROM create_table_test2;  -- 验证数据存在