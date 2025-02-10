-- @testpoint: Regress, Function, DML_Delete, 创建表 delete_test 并插入数据
-- @owner: sunhuiying 
--step1：创建表 delete_test；expect：成功
CREATE TABLE delete_test (
    id SERIAL PRIMARY KEY,
    a INT,
    b text
);

--step2：插入数据；expect：成功
INSERT INTO delete_test (a) VALUES (10);
INSERT INTO delete_test (a, b) VALUES (50, repeat('x', 10000));
INSERT INTO delete_test (a) VALUES (100);

--step3：查询表数据；expect：表中有3行数据
SELECT id, a, char_length(b) FROM delete_test;
--step4：清理表 delete_test；expect：成功，表被删除
DROP TABLE delete_test;