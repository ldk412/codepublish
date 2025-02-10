-- @testpoint: Regress, Function, DML_Delete, 错误的表名引用导致删除失败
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

--step2：尝试使用错误的表名引用删除数据；expect：失败，报错
DELETE FROM delete_test dt WHERE delete_test.a > 25;
-- ERROR: invalid reference to FROM-clause entry for table "delete_test"
-- HINT: Perhaps you meant to reference the table alias "dt".

--step3：查询表数据；expect：表中数据未改变
SELECT id, a, char_length(b) FROM delete_test;

--step4：清理表 delete_test；expect：成功，表被删除
DROP TABLE delete_test;