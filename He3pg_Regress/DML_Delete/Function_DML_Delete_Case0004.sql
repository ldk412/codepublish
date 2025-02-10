-- @testpoint: Regress, Function, DML_Delete, 删除包含 TOASTed 值的行
-- @owner: sunhuiying 
--step1：创建表 delete_test 并插入数据；expect：成功
CREATE TABLE delete_test (
    id SERIAL PRIMARY KEY,
    a INT,
    b text
);
INSERT INTO delete_test (a) VALUES (10);
INSERT INTO delete_test (a, b) VALUES (50, repeat('x', 10000));
INSERT INTO delete_test (a) VALUES (100);

--step2：删除包含 TOASTed 值的行；expect：成功，删除 a > 25 的行
DELETE FROM delete_test WHERE a > 25;

--step3：查询表数据；expect：表中剩余1行数据
SELECT id, a, char_length(b) FROM delete_test;

--step4：清理表 delete_test；expect：成功，表被删除
DROP TABLE delete_test;